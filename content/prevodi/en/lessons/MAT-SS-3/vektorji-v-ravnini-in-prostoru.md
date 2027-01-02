---
izvirnik: 36e6d8bfe8bf
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

**Three hundred and three hundred make three hundred?** Two athletes in training are pulling a heavy sled, each with their own rope. Each pulls with a force of $300\,\mathrm{N}$. The ropes make an angle of $120^\circ$ with each other. With what total force do they pull the sled? The answer is $300\,\mathrm{N}$, as much as a single athlete would pull.

It sounds wrong, but it is not. A force has not only a magnitude but also a direction. When each of them pulls a little to the side, part of their effort cancels out. Quantities with a magnitude and a direction are called **vectors**: a force, a velocity, the displacement of a ball across a pitch.

With vectors you add the displacements of passes, the velocities of a boat and a river, or the forces when pulling. Without them physics, computer games and navigation would get their calculations wrong. Below you will add them and multiply them by numbers. And you will solve the sled puzzle in the middle of the explanation.

## Razlaga

**First, an example.** We set up a coordinate system on a football pitch: the $x$-axis points towards the opponents' goal, the $y$-axis to the left, and the unit is the metre. The ball starts at the origin $O$. The first pass moves it $12\,\mathrm{m}$ forwards and $5\,\mathrm{m}$ to the left. The second pass moves it $3\,\mathrm{m}$ forwards and $4\,\mathrm{m}$ to the left. Where is the ball at the end?

We add the displacements direction by direction: forwards $12 + 3 = 15$, to the left $5 + 4 = 9$. The ball ends up at the point $(15, 9)$. A single pass $15\,\mathrm{m}$ forwards and $9\,\mathrm{m}$ to the left would reach the same target.

And how long are the passes? By Pythagoras' theorem the first is $\sqrt{12^2 + 5^2} = 13\,\mathrm{m}$ long, the second $\sqrt{3^2 + 4^2} = 5\,\mathrm{m}$. In total the ball has travelled $18\,\mathrm{m}$. But it is only $\sqrt{15^2 + 9^2} = \sqrt{306} \approx 17.5\,\mathrm{m}$ from the origin. The same puzzle as with the sled again: the lengths do not add up.

**What a vector is.** We draw each pass as an arrow, a **directed line segment**. A vector has three properties: its **length** (magnitude), its **direction** (the line it lies on) and its **sense** (which way the arrow points). We denote a vector by $\vec a$ and its length by $|\vec a|$.

Two arrows with the same length, direction and sense represent the **same vector**, even if they start in different places. The pass “$12\,\mathrm{m}$ forwards and $5\,\mathrm{m}$ left” is the same vector no matter where on the pitch you play it. So we can move an arrow parallel to itself.

**Adding in a picture.** In the example we drew the second arrow where the first one ends. The sum $\vec a + \vec b$ is the arrow from the start of the first to the end of the second. This is the **triangle rule**.

But you can also draw both arrows from the same point and complete them to a parallelogram. The sum is the diagonal from the common starting point. This is the **parallelogram rule**. Both rules give the same vector, and from the parallelogram you can see that $\vec a + \vec b = \vec b + \vec a$.

**Adding with numbers.** We write a vector in a plane with **components**: $\vec a = (a_x, a_y)$. The first gives the displacement along the $x$-axis, the second along the $y$-axis. In space we add the height: $\vec a = (a_x, a_y, a_z)$. An example is a ball that also flies upwards in a lob. We add component by component, as with the passes:

$$\vec a + \vec b = (a_x + b_x,\ a_y + b_y,\ a_z + b_z)$$

You get the length with Pythagoras' theorem, with one more component in space:

$$|\vec a| = \sqrt{a_x^2 + a_y^2 + a_z^2}$$

:::premisli
We know that $|\vec a + \vec b|$ is usually less than $|\vec a| + |\vec b|$. How must the vectors be placed for these two numbers to be equal?
---
They must have the same direction and sense. Then the second arrow continues the first along the same line and the lengths really do add up. In all other cases the path “round the corner” is longer than the shortcut.
:::

**The sled puzzle.** We draw the forces $\vec F_1$ and $\vec F_2$ from the same point and complete them to a parallelogram. The sides are equally long, so the parallelogram is a **rhombus**. The angle between the forces is $120^\circ$, and the adjacent angle of the rhombus is $180^\circ - 120^\circ = 60^\circ$. The sum of the forces is the diagonal from the common starting point. It bisects the angle $120^\circ$ into two angles of $60^\circ$ and divides the rhombus into two equilateral triangles. So the diagonal is as long as a side: $300\,\mathrm{N}$.

The cosine rule shows the same. Attach $\vec F_2$ to the end of $\vec F_1$: in the resulting triangle the angle between the sides $\vec F_1$ and $\vec F_2$ is $60^\circ$. So $|\vec F|^2 = 300^2 + 300^2 - 2 \cdot 300 \cdot 300 \cdot \cos 60^\circ$, which gives $|\vec F|^2 = 300^2$.

**Multiplying by a number.** What is $\vec a + \vec a$? An arrow that points the same way but is twice as long. We write it as $2\vec a$. In general, $k\vec a$ is the vector you get when you multiply the vector $\vec a$ by a **scalar** $k$ (a real number). In components:

$$k\vec a = (k a_x,\ k a_y,\ k a_z)$$

What $k$ does to the arrow:

| $k$ | length | sense |
|---|---|---|
| $k > 0$ | $k$ times | stays the same |
| $k = 0$ | $0$ | – |
| $k < 0$ | $\lvert k\rvert$ times | is reversed |

For $k > 1$ the length increases, for $0 < k < 1$ it decreases. For $k = 0$ we get the zero vector $\vec 0$.

The vector $(-1)\vec a = -\vec a$ is the **opposite vector**: equally long, pointing the other way. We use it to subtract: $\vec a - \vec b = \vec a + (-\vec b)$.

Vectors that lie on parallel lines are called **collinear**; then $\vec b = k\vec a$ for some number $k$ (if $\vec a$ is not the zero vector). The expression $k\vec a + m\vec b$ is called a **linear combination** of the vectors $\vec a$ and $\vec b$.

:::premisli
A classmate writes: the length of the vector $k\vec a$ is $k \cdot |\vec a|$. Test this for $k = -2$. What goes wrong and what is the correct way to write it?
---
A length cannot be negative. For $k = -2$ the arrow is twice as long, only reversed, so its length is $2|\vec a|$. The sign of the number $k$ affects the sense, its absolute value affects the length.
:::

Open the simulation “Adding and multiplying vectors” below and drag the ends of the vectors $\vec a$ and $\vec b$. Try to make $|\vec a + \vec b| = |\vec a| + |\vec b|$, then try to make $\vec a + \vec b$ the zero vector. With the $k \cdot \vec a$ option move the slider across $0$ and watch when the arrow is reversed.

**Coordinate system and position vector.** A rectangular coordinate system in a plane consists of two perpendicular number lines, the $x$-axis and the $y$-axis, with a common origin $O$ and the same unit. In space we add a third axis $z$, perpendicular to both: the $x$- and $y$-axes lie on the ground, the $z$-axis points upwards. A point in space has three coordinates, for example $T(x, y, z)$.

The **position vector** of a point $T$ is the vector $\vec r_T = \overrightarrow{OT}$ from the origin to the point. Its components are simply the coordinates of the point. The ball in the opening example has the position vector $(15, 9)$ at the end. The vector between two points is the difference of the position vectors:

$$\overrightarrow{AB} = \vec r_B - \vec r_A$$

A drone takes off from the ground at the point $A(1, 2, 0)$ and flies to the point $B(4, 6, 12)$, with coordinates in metres. Its displacement is $\overrightarrow{AB} = (4 - 1,\ 6 - 2,\ 12 - 0) = (3, 4, 12)$, of length $\sqrt{9 + 16 + 144} = 13\,\mathrm{m}$.

**Basis.** Two vectors $\vec a$ and $\vec b$ in a plane that are not collinear form a **basis of the plane**. Every vector of the plane can be written as a linear combination $k\vec a + m\vec b$, and in only one way. The numbers $k$ and $m$ are the coefficients of the vector in this basis. In space a basis is formed by three vectors that are not coplanar: drawn from the same point, they do not lie in the same plane. Every vector in space is then equal to $k\vec a + m\vec b + n\vec c$ in exactly one way. The most convenient is the **standard basis** of unit vectors in the directions of the axes; in it the coefficients are simply the components $a_x$, $a_y$, $a_z$ (see “More precisely”). Example 4 below expands the vector $(9, 4)$ in the basis $(1, 2)$, $(3, -1)$.

**Resolving a force along given directions.** We can reverse the addition. A force $\vec F$ and two directions are given. Through the start of the force we draw lines in these directions, and through its tip lines parallel to them. The result is a parallelogram whose sides are the **components** of the force, $\vec F_1$ and $\vec F_2$:

$$\vec F = \vec F_1 + \vec F_2$$

This is the expansion of the force in the basis of vectors in the given directions. Two tugboats pull a ship in the directions $(3, 1)$ and $(1, 2)$, and the total force must be $\vec F = (50, 50)\,\mathrm{kN}$. In the picture one unit is $10\,\mathrm{kN}$:

:::risba skica
opis: The force F from the origin O to the point (5, 5), one unit is 10 kN. Grey dashed lines through O show the directions of the tugboats, in the direction (3, 1) and in the direction (1, 2). From the tip of the force dashed parallel lines go to the points (3, 1) and (2, 4). The result is a parallelogram with sides F₁ from O to (3, 1) and F₂ from O to (2, 4); the force F is its diagonal.
območje: -0,5; -0,5 .. 6,5; 5,8
enota: 40
mreža: da
črta: 0; 0 -> 6; 2 | siva črtkano
črta: 0; 0 -> 2,8; 5,6 | siva črtkano
črta: 3; 1 -> 5; 5 -> 2; 4 | siva črtkano
puščica: 0; 0 -> 3; 1 | F_1 | pod | modra
puščica: 0; 0 -> 2; 4 | F_2 | levo | oranžna
puščica: 0; 0 -> 5; 5 | F | desno | zelena
točka: 0; 0 | O | levo
:::

From the picture we read $\vec F_1 = (30, 10)\,\mathrm{kN}$ and $\vec F_2 = (20, 40)\,\mathrm{kN}$; Example 5 checks this by calculation. When the directions are perpendicular, each component is the orthogonal projection of the force onto its direction.

## Rešeni primeri

### Example 1: Two runs and a pass

A player's run $\vec a = (4, -1)\,\mathrm{m}$ is drawn on a tactics board; the player repeats it twice and then makes another displacement $\vec b = (-2, 3)\,\mathrm{m}$. Which vector describes their total displacement, and how far are they from the starting point?

**Podatki:** $\vec a = (4, -1)\,\mathrm{m}$, $\vec b = (-2, 3)\,\mathrm{m}$, the run $\vec a$ twice
**Iščemo:** the total displacement $\vec s = 2\vec a + \vec b$ and its length $|\vec s|$

:::formula
$\vec s = 2\vec a + \vec b = (2a_x + b_x,\ 2a_y + b_y)$, $|\vec s| = \sqrt{s_x^2 + s_y^2}$
:::

**Rešitev:**

1. First the multiplication by a scalar: $2\vec a = (2 \cdot 4,\ 2 \cdot (-1)) = (8, -2)$.
2. Then the addition by components: $\vec s = (8 + (-2),\ -2 + 3) = (6, 1)$.
3. Length: $|\vec s| = \sqrt{6^2 + 1^2} = \sqrt{37} \approx 6.08$.
4. Answer: the total displacement is $\vec s = (6, 1)\,\mathrm{m}$; the player is approximately $6.1\,\mathrm{m}$ from the starting point.

### Example 2: A drone above the pitch

A drone filming a match first moves by $\vec a = (6, 2, 3)\,\mathrm{m}$, then twice in a row by $\vec b = (-2, 4, -1)\,\mathrm{m}$. The third component is the height. What is the total displacement, and how far is the drone from its initial position?

**Podatki:** $\vec a = (6, 2, 3)\,\mathrm{m}$, $\vec b = (-2, 4, -1)\,\mathrm{m}$, the displacement $\vec b$ twice
**Iščemo:** $\vec s = \vec a + 2\vec b$ and $|\vec s|$

:::formula
$\vec s = \vec a + 2\vec b$, $|\vec s| = \sqrt{s_x^2 + s_y^2 + s_z^2}$
:::

**Rešitev:**

1. $2\vec b = (-4, 8, -2)$, we multiply each component by $2$.
2. $\vec s = (6 - 4,\ 2 + 8,\ 3 - 2) = (2, 10, 1)$.
3. Length: $|\vec s| = \sqrt{2^2 + 10^2 + 1^2} = \sqrt{105} \approx 10.25$.
4. Answer: the drone has moved by $(2, 10, 1)\,\mathrm{m}$; it is approximately $10.2\,\mathrm{m}$ from its initial position. At the end it is $1\,\mathrm{m}$ higher than at the start.

### Example 3: A kayak across a river (two steps)

A kayaker paddles at right angles to the bank with a speed of $3\,\mathrm{m/s}$ relative to the water. The river flows parallel to the bank with a speed of $1.2\,\mathrm{m/s}$ and is $60\,\mathrm{m}$ wide. How fast does the kayak move relative to the bank? How far does the river carry it before it reaches the other side? We separate the components with a comma, so that they do not get mixed up with the decimal point.

**Podatki:** velocity of the kayak relative to the water $\vec v_k = (0,\ 3)\,\mathrm{m/s}$, velocity of the river $\vec v_r = (1.2,\ 0)\,\mathrm{m/s}$, width of the river $60\,\mathrm{m}$ ($x$-axis along the bank, $y$-axis across the river)
**Iščemo:** the velocity $\vec v$ relative to the bank, its magnitude $|\vec v|$ and the shift along the bank

:::formula
$\vec v = \vec v_k + \vec v_r$, displacement $\vec s = t \cdot \vec v$
:::

**Rešitev:**

1. We add the velocities: $\vec v = (0 + 1.2,\ 3 + 0) = (1.2,\ 3)\,\mathrm{m/s}$.
2. Magnitude: $|\vec v| = \sqrt{1.2^2 + 3^2} = \sqrt{10.44} \approx 3.23\,\mathrm{m/s}$.
3. The crossing time is determined only by the component across the river: $t = \dfrac{60\,\mathrm{m}}{3\,\mathrm{m/s}} = 20\,\mathrm{s}$. The current does not slow the kayak down, because it flows at right angles to this direction.
4. The displacement is the vector $\vec v$ multiplied by the scalar $t$: $\vec s = 20 \cdot (1.2,\ 3) = (24,\ 60)\,\mathrm{m}$.
5. Answer: the kayak moves at approximately $3.23\,\mathrm{m/s}$; the river carries it $24\,\mathrm{m}$ downstream along the bank.

### Example 4: your turn

In a computer game a character moves with only two commands: a step $\vec a = (1, 2)$ and a jump $\vec b = (3, -1)$. The character has to get from the origin to the point $(9, 4)$. How many times must it take a step and how many times a jump?

**Podatki:** $\vec a = (1, 2)$, $\vec b = (3, -1)$, target $\vec c = (9, 4)$
**Iščemo:** the numbers $k$ and $m$ such that $k\vec a + m\vec b = \vec c$

:::formula
$k\vec a + m\vec b = \vec c$, in components: $k a_x + m b_x = c_x$ and $k a_y + m b_y = c_y$
:::

**Rešitev:**

1. The $x$ component: $k + 3m = 9$.
2. The $y$ component: $2k - m = 4$, which gives $m = 2k - 4$.
3. Substitute $m$ into the first equation, calculate $k$ and $m$ and check:

:::premisli
What are $k$ and $m$?
---
$k + 3(2k - 4) = 9$, so $7k = 21$ and $k = 3$. Then $m = 2 \cdot 3 - 4 = 2$. Check: $3 \cdot (1, 2) + 2 \cdot (3, -1) = (3 + 6,\ 6 - 2) = (9, 4)$. The character takes three steps and two jumps.
:::

### Example 5: two tugboats

Two tugboats have to move a ship with a total force $\vec F = (50, 50)\,\mathrm{kN}$. The first pulls in the direction $\vec a = (3, 1)$, the second in the direction $\vec b = (1, 2)$. With what force must each of them pull?

**Podatki:** $\vec F = (50, 50)\,\mathrm{kN}$, directions $\vec a = (3, 1)$ and $\vec b = (1, 2)$
**Iščemo:** the components $\vec F_1 = k\vec a$ and $\vec F_2 = m\vec b$ and their magnitudes

:::formula
$\vec F = k\vec a + m\vec b$, in components: $k a_x + m b_x = F_x$ and $k a_y + m b_y = F_y$
:::

**Rešitev:**

1. The $x$ component: $3k + m = 50$, which gives $m = 50 - 3k$.
2. The $y$ component: $k + 2m = 50$. We substitute: $k + 100 - 6k = 50$, so $5k = 50$ and $k = 10$. Then $m = 50 - 30 = 20$.
3. Components: $\vec F_1 = 10 \cdot (3, 1) = (30, 10)\,\mathrm{kN}$ and $\vec F_2 = 20 \cdot (1, 2) = (20, 40)\,\mathrm{kN}$. Check: $(30 + 20,\ 10 + 40) = (50, 50)$.
4. Magnitudes: $|\vec F_1| = \sqrt{30^2 + 10^2} = \sqrt{1000} \approx 31.6\,\mathrm{kN}$ and $|\vec F_2| = \sqrt{20^2 + 40^2} = \sqrt{2000} \approx 44.7\,\mathrm{kN}$.
5. Answer: the first tugboat pulls with a force of approximately $31.6\,\mathrm{kN}$, the second with approximately $44.7\,\mathrm{kN}$. Together this is approximately $76.3\,\mathrm{kN}$, but the ship receives only $|\vec F| = \sqrt{5000} \approx 70.7\,\mathrm{kN}$. Because each pulls a little to the side, part of the effort cancels out, as with the sled.

## Pogoste napake

- **The lengths simply add up.** Wrong: $|\vec a + \vec b| = |\vec a| + |\vec b|$, so that two forces of $300\,\mathrm{N}$ would give $600\,\mathrm{N}$. This is true only for vectors with the same direction and sense. Add the components and only then calculate the length.
- **The scalar only with the first component.** For $3 \cdot (2, -3, 1)$ someone writes $(6, -3, 1)$. The number $k$ stretches the whole arrow, so multiply *every* component: $(6, -9, 3)$.
- **A minus in front of a negative component.** For $\vec a - \vec b$ with $a_x = 6$ and $b_x = -1$ you calculate $6 - 1$ instead of $6 - (-1) = 7$. Write negative components in brackets.
- **“A negative $k$ makes a negative length.”** A length is always non-negative. A negative $k$ reverses the sense, while the length is $|k| \cdot |\vec a|$.

## Povzetek

- A **vector** has a length, a direction and a sense.
- Equal arrows in different places are the same vector.
- **Sum**: the triangle rule (you attach the arrow to the end of the first) or the parallelogram rule (diagonal).

**In components:**

$$\vec a + \vec b = (a_x + b_x,\ a_y + b_y,\ a_z + b_z)$$

$$k\vec a = (ka_x,\ ka_y,\ ka_z)$$

- $k < 0$ reverses the sense; $|k\vec a| = |k| \cdot |\vec a|$.
- **Difference**: $\vec a - \vec b = \vec a + (-\vec b)$.

**Length** (in a plane without $a_z$):

$$|\vec a| = \sqrt{a_x^2 + a_y^2 + a_z^2}$$

**Triangle inequality** (equality only for vectors with the same direction and sense):

$$|\vec a + \vec b| \le |\vec a| + |\vec b|$$

- The **position vector** $\vec r_T = \overrightarrow{OT}$ has the coordinates of the point $T$ as its components.
- We have $\overrightarrow{AB} = \vec r_B - \vec r_A$.
- A **basis** of a plane is formed by two non-collinear vectors, a basis of space by three non-coplanar ones.
- Resolving a force along given directions is an expansion in a basis (parallelogram).

## Ponovitev

**Formule**
- $\vec a + \vec b = (a_x + b_x,\ a_y + b_y,\ a_z + b_z)$ (learn by heart)
- $k\vec a = (ka_x,\ ka_y,\ ka_z)$ (learn by heart)
- $|\vec a| = \sqrt{a_x^2 + a_y^2 + a_z^2}$ (learn by heart)
- $|k\vec a| = |k| \cdot |\vec a|$ (learn by heart)
- $\overrightarrow{AB} = \vec r_B - \vec r_A$ (learn by heart)
- collinear: $\vec b = k\vec a$ (learn by heart)

**Postopek**
1. Write the position vectors of the points or the vectors in components.
2. Add, subtract or multiply by a number component by component.
3. Calculate the length from the components you get.
4. For collinearity or an expansion in a basis write the equation in components and solve the system.

**Pazi na**
- $|\vec a + \vec b| \ne |\vec a| + |\vec b|$: first add the components, then calculate the length.
- Multiply every component by the number $k$.
- Write negative components in brackets: $6 - (-1) = 7$, not $5$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

The vectors $\vec a = (2, p, -3)$ and $\vec b = (q, 6, 9)$ are collinear. Calculate the numbers $p$ and $q$.

**Rešitev:**

1. The vector $\vec a$ is not the zero vector and the vectors are collinear, so $\vec b = k\vec a$ for some number $k$. In components: $q = 2k$, $6 = kp$ and $9 = -3k$.
2. From the third component: $k = \frac{9}{-3} = -3$.
3. Then $q = 2 \cdot (-3) = -6$, and from $6 = -3p$ it follows that $p = -2$.
4. Check: $\vec a = (2, -2, -3)$ and $\vec b = (-6, 6, 9) = -3\vec a$.
5. Answer: $p = -2$, $q = -6$.

**Točkovanje:** 1 mark for writing $\vec b = k\vec a$ in components, 1 mark for $k = -3$, 1 mark for $p = -2$ and $q = -6$.

### Question 2: shorter structured question, 8 marks, Paper 1 (no calculator)

The points $A(1, 0, 2)$, $B(3, 2, 3)$ and $C(1, 3, 5)$ are given.

a) Calculate the vectors $\overrightarrow{AB}$ and $\overrightarrow{BC}$. (1 mark)
b) Find the coordinates of the point $D$ such that the quadrilateral $ABCD$ is a parallelogram. (2 marks)
c) Calculate the lengths of the sides $AB$ and $BC$ and the length of the diagonal $AC$. Justify that the parallelogram $ABCD$ is a square. (3 marks)
d) The point $E(3, 5, 6)$ is also given. Write the vector $\overrightarrow{AE}$ as a linear combination of the vectors $\overrightarrow{AB}$ and $\overrightarrow{BC}$ and justify that the point $E$ lies in the plane of the parallelogram $ABCD$. (2 marks)

**Rešitev:**

1. a) $\overrightarrow{AB} = (3 - 1,\ 2 - 0,\ 3 - 2) = (2, 2, 1)$ and $\overrightarrow{BC} = (1 - 3,\ 3 - 2,\ 5 - 3) = (-2, 1, 2)$.
2. b) In the parallelogram $ABCD$ we have $\overrightarrow{AD} = \overrightarrow{BC}$. So the position vector of the point $D$ (the vector from the origin $O$ to $D$) is $\overrightarrow{OD} = \overrightarrow{OA} + \overrightarrow{BC} = (1 - 2,\ 0 + 1,\ 2 + 2) = (-1, 1, 4)$.
3. b) Check: $\overrightarrow{DC} = (1 + 1,\ 3 - 1,\ 5 - 4) = (2, 2, 1)$, which equals $\overrightarrow{AB}$.
4. c) $|\overrightarrow{AB}| = \sqrt{2^2 + 2^2 + 1^2} = \sqrt{9} = 3$ and $|\overrightarrow{BC}| = \sqrt{(-2)^2 + 1^2 + 2^2} = \sqrt{9} = 3$.
5. c) $\overrightarrow{AC} = (1 - 1,\ 3 - 0,\ 5 - 2) = (0, 3, 3)$, so $|\overrightarrow{AC}| = \sqrt{0 + 9 + 9} = \sqrt{18} = 3\sqrt{2}$.
6. c) Opposite sides of a parallelogram are equally long, and the adjacent sides $AB$ and $BC$ are also equally long, so all four sides measure $3$ and $ABCD$ is a rhombus. Since $|\overrightarrow{AB}|^2 + |\overrightarrow{BC}|^2 = 9 + 9 = 18 = |\overrightarrow{AC}|^2$, the angle at the vertex $B$ is a right angle by the converse of Pythagoras' theorem. A rhombus with a right angle is a square. (The right angle at $B$ is also shown by the dot product $\overrightarrow{AB} \cdot \overrightarrow{BC} = -4 + 2 + 2 = 0$.)
7. d) $\overrightarrow{AE} = (3 - 1,\ 5 - 0,\ 6 - 2) = (2, 5, 4)$. We are looking for numbers $k$ and $m$ such that $k\overrightarrow{AB} + m\overrightarrow{BC} = \overrightarrow{AE}$. In components: $2k - 2m = 2$, $2k + m = 5$ and $k + 2m = 4$.
8. d) We subtract the first equation from the second: $3m = 3$, so $m = 1$ and $k = 2$. The third equation also holds: $2 + 2 \cdot 1 = 4$. So $\overrightarrow{AE} = 2\overrightarrow{AB} + \overrightarrow{BC}$.
9. d) The vector $\overrightarrow{AE}$ is a linear combination of the vectors $\overrightarrow{AB}$ and $\overrightarrow{AD} = \overrightarrow{BC}$, so these three vectors are coplanar. The point $E$ therefore lies in the plane through $A$ determined by the sides $AB$ and $AD$, that is, in the plane of the parallelogram.
10. Answer: a) $\overrightarrow{AB} = (2, 2, 1)$, $\overrightarrow{BC} = (-2, 1, 2)$; b) $D(-1, 1, 4)$; c) $|\overrightarrow{AB}| = |\overrightarrow{BC}| = 3$, $|\overrightarrow{AC}| = 3\sqrt{2}$, $ABCD$ is a square (all sides measure $3$, the angle at $B$ is a right angle); d) $\overrightarrow{AE} = 2\overrightarrow{AB} + \overrightarrow{BC}$, the point $E$ lies in the plane of the parallelogram.

**Točkovanje:** a) 1 mark for both vectors; b) 1 mark for the relation $\overrightarrow{AD} = \overrightarrow{BC}$ (or $\overrightarrow{OD} = \overrightarrow{OA} + \overrightarrow{BC}$), 1 mark for $D(-1, 1, 4)$; c) 1 mark for both side lengths $3$, 1 mark for $|\overrightarrow{AC}| = 3\sqrt{2}$, 1 mark for the justification (equal sides and a right angle at $B$, with the converse of Pythagoras' theorem or with $\overrightarrow{AB} \cdot \overrightarrow{BC} = 0$) and the conclusion that $ABCD$ is a square; d) 1 mark for $k = 2$ and $m = 1$ from the system, 1 mark for checking the third equation and the conclusion about the plane.

### Oral question 1

:::premisli
When are two vectors collinear, and when are three vectors coplanar?
---
Two vectors are collinear if they lie on the same line or on parallel lines. If $\vec a \ne \vec 0$, then $\vec a$ and $\vec b$ are collinear exactly when $\vec b = k\vec a$ for some real number $k$. Three vectors are coplanar if, drawn from a common point, they can be placed in the same plane. If $\vec a$ and $\vec b$ are not collinear, then $\vec a$, $\vec b$ and $\vec c$ are coplanar exactly when $\vec c = k\vec a + m\vec b$ for some real numbers $k$ and $m$. Three vectors that are not coplanar form a basis of space.
:::

### Oral question 2

:::premisli
Describe the triangle rule and the parallelogram rule for adding vectors, and justify that vector addition is commutative.
---
By the triangle rule we move the second vector parallel to itself so that it starts at the endpoint of the first; the sum is the vector from the start of the first to the end of the second. By the parallelogram rule we draw both vectors from the same point and complete them to a parallelogram; the sum is the diagonal from the common starting point. Opposite sides of a parallelogram represent the same vector, so along one path around the edge we get $\vec a + \vec b$, and along the other $\vec b + \vec a$. Both paths end at the same vertex, so $\vec a + \vec b = \vec b + \vec a$.
:::

### Oral question 3

:::premisli
Give an example of a basis of the plane that does not consist of the unit vectors in the directions of the axes, and resolve one vector in it.
---
A basis of the plane is formed by any two non-collinear vectors, for example $\vec a = (1, 1)$ and $\vec b = (1, -1)$, since neither is a multiple of the other. Every vector of the plane can be written in exactly one way as a linear combination $k\vec a + m\vec b$ of the basis vectors. For the vector $\vec c = (5, 1)$ we get from $k\vec a + m\vec b = \vec c$, in components, the system $k + m = 5$ and $k - m = 1$. This gives $k = 3$ and $m = 2$, so $\vec c = 3\vec a + 2\vec b$, which is confirmed by the check $3 \cdot (1, 1) + 2 \cdot (1, -1) = (5, 1)$.
:::

## Drugače: Z analogijo

A vector is like **an instruction on a treasure map**: “3 steps east, 1 north”. The instruction does not say where you are standing. It only says how you move. That is why the same instruction, carried out in two places, is the same vector.

- **Addition** means that you carry out the instructions one after the other. The order does not matter: either way you end up in the same place.
- **Multiplying by $k = 3$** means that you repeat the instruction three times. With $k = \frac{1}{2}$ you take only half of each step.
- **A negative $k$** means that you carry out the instruction in reverse: you walk west and south.
- **Length** is the straight-line distance from start to end, not the number of steps you took.

## Drugače: Bolj natančno

**A vector as a class of arrows.** Mathematically a vector is the set of all directed line segments that agree in length, direction and sense. Each arrow is only one representative. That is why we may draw a vector from any point.

**Rules of calculation.** For all vectors $\vec a$, $\vec b$, $\vec c$ and numbers $k$, $m$ we have:

- $\vec a + \vec b = \vec b + \vec a$ and $(\vec a + \vec b) + \vec c = \vec a + (\vec b + \vec c)$,
- $\vec a + \vec 0 = \vec a$ and $\vec a + (-\vec a) = \vec 0$,
- $k(\vec a + \vec b) = k\vec a + k\vec b$ and $(k + m)\vec a = k\vec a + m\vec a$,
- $k(m\vec a) = (km)\vec a$ and $1 \cdot \vec a = \vec a$.

All of them follow from the rules for real numbers, because we calculate component by component.

**Basis.** We denote the unit vectors in the directions of the axes by $\vec i = (1, 0, 0)$, $\vec j = (0, 1, 0)$ and $\vec k = (0, 0, 1)$. Every vector is a linear combination of them: $\vec a = a_x\vec i + a_y\vec j + a_z\vec k$. So the components are the coefficients in this expression.

**Triangle inequality.** The vectors $\vec a$, $\vec b$ and $\vec a + \vec b$ form a triangle. In a triangle each side is shorter than the sum of the other two, so $|\vec a + \vec b| \le |\vec a| + |\vec b|$. Equality holds only when the triangle “flattens” into a line segment, that is, for vectors with the same direction and sense.

## Preveri se

? A tactics board shows two arrows that represent the displacements of two players. When do they represent the same vector?
- When they start at the same point.
~ The starting point is not a property of a vector. We can move an arrow parallel to itself and the vector stays the same.
+ When they have the same length, direction and sense, even if they start in different places.
- When they are equally long.
~ Equally long arrows can point in completely different directions, for example forwards and backwards.
- When they lie on parallel lines.
~ Parallel arrows have the same direction, but they can have different lengths or opposite senses.
> A vector is determined by its length, direction and sense. Where the arrow starts does not matter.

? Two forces of $5\,\mathrm{N}$ each pull the same body. The angle between them is $0^\circ$, $90^\circ$, $120^\circ$ or $180^\circ$. Order the cases from the largest to the smallest total force.
+ $0^\circ$, $90^\circ$, $120^\circ$, $180^\circ$
- $180^\circ$, $120^\circ$, $90^\circ$, $0^\circ$
~ A larger angle does not mean a larger sum. The more the forces point apart, the more they cancel out.
- $90^\circ$, $0^\circ$, $120^\circ$, $180^\circ$
~ Perpendicular forces do not support each other most. They support each other most when they point the same way.
- All the cases give $10\,\mathrm{N}$.
~ That would be true if the magnitudes simply added up. We add vectors, not lengths.
> The total forces are $10\,\mathrm{N}$, approximately $7.07\,\mathrm{N}$, $5\,\mathrm{N}$ and $0\,\mathrm{N}$. A larger angle means a smaller sum.

? What happens to the vector $\vec a$ if we multiply it by $-2$?
- It becomes half as long.
~ It becomes shorter for $0 < |k| < 1$. For $|k| = 2$ it is twice as long.
- It keeps its sense, but its length becomes negative.
~ A length cannot be negative. A negative sign reverses the sense.
+ It is reversed and becomes twice as long.
- Only its first component is reversed.
~ A scalar multiplies all the components, so the whole arrow is reversed.
> $|-2\vec a| = 2|\vec a|$, and the minus sign reverses the sense.

? You are given $\vec a = (2, -3, 1)$ and $\vec b = (-1, 4, 0)$. What is $3\vec a - \vec b$?
- $(5, -5, 3)$
~ That is $3\vec a + \vec b$. You have to subtract the vector $\vec b$.
- $(5, -13, 3)$
~ For the first component you calculated $6 - 1$. The correct calculation is $6 - (-1) = 7$.
- $(7, -13, 1)$
~ You did not multiply the third component by $3$. A scalar multiplies all the components.
+ $(7, -13, 3)$
> $3\vec a = (6, -9, 3)$, then $3\vec a - \vec b = (6 + 1,\ -9 - 4,\ 3 - 0) = (7, -13, 3)$.

? A swimmer swims at right angles to the current of a river with a speed of $1.5\,\mathrm{m/s}$ relative to the water, and the river flows at $2\,\mathrm{m/s}$. How fast does the swimmer move relative to the bank?
- $3.5\,\mathrm{m/s}$
~ You added the magnitudes as if the velocities pointed the same way. Add perpendicular velocities as vectors.
- $0.5\,\mathrm{m/s}$
~ The difference of the magnitudes would be right only for opposite directions. Here the velocities are perpendicular.
+ $2.5\,\mathrm{m/s}$
- $6.25\,\mathrm{m/s}$
~ That is $|\vec v|^2$. You forgot to take the square root.
> $\vec v = (2,\ 1.5)\,\mathrm{m/s}$, so $|\vec v| = \sqrt{2^2 + 1.5^2} = \sqrt{6.25} = 2.5\,\mathrm{m/s}$.

? (no calculator) Two points have coordinates $A(2, -1, 3)$ and $B(5, 3, 3)$. What is the distance between them, that is $|\overrightarrow{AB}|$?
= 5 | 0
~ 9.43 | You added the position vectors. The vector $\overrightarrow{AB}$ is the difference $\vec r_B - \vec r_A$.
~ 6.56 | That is the length of the position vector of the point $B$, that is, the distance of $B$ from the origin.
> $\overrightarrow{AB} = \vec r_B - \vec r_A = (3, 4, 0)$, so $|\overrightarrow{AB}| = \sqrt{9 + 16 + 0} = 5$.

? We resolve the force $\vec F = (8, 1)\,\mathrm{N}$ along the directions of the basis vectors $\vec a = (2, 1)$ and $\vec b = (1, -1)$, so $\vec F = k\vec a + m\vec b$. What is $k$?
= 3 | 0
~ 2 | That is $m$, the coefficient in front of $\vec b$. From $2k + m = 8$ and $k - m = 1$ it follows that $3k = 9$.
> In components: $2k + m = 8$ and $k - m = 1$. We add: $3k = 9$, so $k = 3$ and $m = 2$. Check: $3 \cdot (2, 1) + 2 \cdot (1, -1) = (8, 1)$.

<<RACUN
resi: 9=-3*k | k | -3
resi: 6=-3*p | p | -2
vrednost: 2*(-3) | -6
vrednost: sqrt(2^2+2^2+1^2) | 3
vrednost: sqrt((-2)^2+1^2+2^2) | 3
vrednost: sqrt(0^2+3^2+3^2) | 3*sqrt(2)
vrednost: 3^2+3^2 | 18
vrednost: 2*(-2)+2*1+1*2 | 0
resi: 2*k-2*m=2, 2*k+m=5 | k, m | k=2, m=1
vrednost: 2+2*1 | 4
vrednost: 2*2-2*1 | 2
vrednost: 2*2+1 | 5
resi: k+m=5, k-m=1 | k, m | k=3, m=2
vrednost: 3*1+2*(-1) | 1
vrednost: sqrt(3^2+4^2+12^2) | 13
resi: 3*k+m=50, k+2*m=50 | k, m | k=10, m=20
vrednost: sqrt(30^2+10^2) | 31.6
vrednost: sqrt(20^2+40^2) | 44.7
vrednost: sqrt(1000)+sqrt(2000) | 76.3
vrednost: sqrt(50^2+50^2) | 70.7
vrednost: sqrt(3^2+4^2+0^2) | 5
vrednost: sqrt(7^2+2^2+6^2) | 9.43
vrednost: sqrt(5^2+3^2+3^2) | 6.56
resi: 2*k+m=8, k-m=1 | k, m | k=3, m=2
>>

:::simboli
\vec a, \vec b, \vec c | vector | | | length $\lvert\vec a\rvert = \sqrt{a_x^2 + a_y^2 + a_z^2}$
a_x, a_y, a_z | components of the vector $\vec a$ | | | displacement along the $x$-, $y$- and $z$-axes
b_x, b_y, b_z | components of the vector $\vec b$ | | |
c_x, c_y | components of the vector $\vec c$ | | |
k, m, n | scalars (real numbers), coefficients in a basis | | – | in Example 4 the number of steps and jumps, in Example 5 the coefficients in front of the tugboat directions
\vec s | total displacement | | m | $\lvert\vec s\rvert$ is the distance from the starting point; in Example 1 $\vec s = 2\vec a + \vec b$, in Example 2 $\vec a + 2\vec b$, in Example 3 $t\vec v$
s_x, s_y, s_z | components of the displacement $\vec s$ | | m |
\vec v | velocity of the kayak relative to the bank | \vec v = \vec v_k + \vec v_r | m/s |
\vec v_k | velocity of the kayak relative to the water | | m/s |
\vec v_r | velocity of the river | | m/s |
t | crossing time | | s |
O | origin of the coordinate system | |
\vec r_T, \vec r_A, \vec r_B | position vector of the point $T$, $A$, $B$ | \vec r_T = \overrightarrow{OT} | | the components are the coordinates of the point
A, B | points (for the drone, the initial and final positions) | | | $\overrightarrow{AB} = \vec r_B - \vec r_A$
\vec F | force (in Example 5 the total force of the tugboats) | \vec F = \vec F_1 + \vec F_2 | kN | for the sled, the total force of the athletes in N
\vec F_1, \vec F_2 | components of the force in the given directions | | kN | for the sled, the forces of the athletes in N
F_x, F_y | components of the force $\vec F$ | | kN |
:::
