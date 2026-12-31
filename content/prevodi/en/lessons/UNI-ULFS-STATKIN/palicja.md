---
izvirnik: c4c737a1389f
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

As railways spread across Europe and America in the 19th century, they needed thousands of bridges, first of wood and soon of iron. The builders put them together from straight members in triangles, and this is how the trusses came about that we still name after their inventors (Howe, Pratt). For a long time they were sized by experience, and quite a few bridges collapsed under a train. The American engineer Squire Whipple was among the first to show that the force in **every** member can be calculated from the equilibrium of the joints alone. The German engineer August Ritter later described an even quicker way to the force in a chosen member, the method of sections, which is also called Ritter's method after him.

Today trusses carry the roofs of halls, cranes, power line towers, stages and bridges. On many bridges strain gauges are glued to the members and send data about the strains all the time; a computer uses them to check continuously whether the forces agree with the calculation. To be able to read the measurement, you must be able to calculate what force there should be in a member and whether it is tensile or compressive. That is what the method of joints and the method of sections are for.

## Razlaga

### An example first

A simple roof is carried by the triangle $ABC$: $A(0, 0)$ is a pinned support, $B(4, 0)$ a roller support, and the apex $C(2, 1.5)$ is loaded with a force of $10\,\mathrm{kN}$ downwards (the units are metres). The members are $AB$, $AC$ and $BC$.

1. **Reactions of the whole triangle.** The load is symmetric: $A_y = B = 5\,\mathrm{kN}$, $A_x = 0$.
2. **We isolate joint $A$.** The reaction $A_y$ and the forces of the members $AB$ and $AC$ act on it. Member $AC$ has length $2.5\,\mathrm{m}$ and direction $(0.8, 0.6)$. We draw both member forces as if the members were pulling the joint towards themselves (tension).
3. **Equilibrium of the joint.** Vertically: $5 + 0.6\,S_{AC} = 0$, so $S_{AC} \approx -8.33\,\mathrm{kN}$. Horizontally: $S_{AB} + 0.8\,S_{AC} = 0$, so $S_{AB} \approx 6.67\,\mathrm{kN}$.
4. **Meaning of the signs.** $S_{AB} > 0$: the bottom member is stretched (tension), it holds the feet of the triangle together. $S_{AC} < 0$: the inclined member is squeezed (compression).

This calculation contains four ideas that hold for every truss: the model of an ideal truss, counting equations and unknowns, the equilibrium of a joint, and the meaning of the sign of the axial force. Each of them gets its own section.

### The ideal truss

**Definition.** An **ideal truss** is a structure made of straight members for which:

1. the members are connected at the joints by frictionless pins;
2. external forces (loads and reactions) act only at the joints;
3. the self-weight of the members is neglected or shared between their ends.

Real trusses have welded or bolted joints, but because the members are slender, this model is very good.

**Theorem.** In an ideal truss every member is a **two-force member**: it is loaded only by two equal and opposite forces at its ends, which lie along the axis of the member.

**Proof.** Only the forces of the pins at the two ends act on the member (there are no forces along its length, and a pin transmits no moment). From $\sum\vec{F} = 0$ they are equal and opposite. From $\sum M = 0$ about one end, the line of action of the force at the other end must pass through the first end, so it lies on the line between them, the axis of the member. $\square$

Each member therefore has just one unknown: the **axial force** $S$. Convention: $S > 0$ means **tension** (the member pulls the two joints together), $S < 0$ **compression** (the member pushes them apart). In the diagram of a joint we always draw the member force **pointing away from the joint** (tension); the sign of the result then tells us by itself which is true.

### Static determinacy

A truss with $v$ joints has two equations for each joint ($\sum F_x = 0$, $\sum F_y = 0$), $2v$ in total. The unknowns are the axial forces of $p$ members and $r$ reactions.

**Condition.** A plane truss can be statically determinate only if

$$2v = p + r.$$

If $2v > p + r$, it is a mechanism; if $2v < p + r$, it is statically indeterminate. The condition is necessary but not sufficient: the members must be arranged so that the truss is geometrically stable. This is certain for a **simple truss**: we start with a triangle and each time add a new joint with two members that are not on the same line. Each step adds $1$ joint and $2$ members, so the condition stays satisfied. The three equations of the whole truss are not additional ones: they follow from the equations of the joints.

In the example above: $v = 3$, $p = 3$, $r = 3$, and $2 \cdot 3 = 3 + 3$.

:::premisli
A square frame of four members with pins at the corners rests on a pinned support and a roller support. Is it statically determinate? What happens if you add one diagonal?
---
Without the diagonal: $v = 4$, $p = 4$, $r = 3$, $2v = 8 > 7$; it is a mechanism, the square can be skewed into a rhombus. With the diagonal we have $p = 5$ and $8 = 5 + 3$: the frame splits into two triangles and becomes rigid. This is exactly why trusses are built from triangles.
:::

### The method of joints

Let us generalise the procedure we used in the opening example:

1. Check $2v = p + r$ and calculate the reactions from the equilibrium of the whole truss.
2. Find a joint with at most **two** unknown member forces.
3. Isolate it, draw the forces of the unknown members pointing away from the joint and write $\sum F_x = 0$, $\sum F_y = 0$.
4. Move on to a neighbouring joint, where there are now again at most two unknown members.
5. The last joints serve as a check.

You get the direction of a member from the coordinates: the member from joint $i$ towards $j$ has the direction vector $(x_j - x_i,\ y_j - y_i)/l_{ij}$.

**Zero-force members.** The equilibrium of a joint gives two rules that save you a lot of calculation:

- If only two members meet at an **unloaded** joint and they are not on the same line, both are zero-force members.
- If three members meet at an **unloaded** joint and two of them are on the same line, the third is a zero-force member.

Proof of the second rule: place the $y$ axis perpendicular to the common line of the first two members. In the equation $\sum F_y = 0$ only the third member remains, so its force is zero. Under this load a zero-force member carries nothing, but it is not superfluous: under a different load it may carry a force, and it also shortens the buckling length of the compression members and maintains the geometry.

### The method of sections (Ritter's method)

With the method of joints we have to “walk through” all the joints from the support to reach a member in the middle of the truss. When we need only a few members, the method of sections is quicker:

1. Calculate the reactions.
2. Cut the truss through **at most three** members that do not all intersect at the same point and are not all parallel, including the member you are looking for.
3. Write the equilibrium for the left or the right part: replace the cut members by axial forces (pointing away from the part you are looking at).
4. Write the moment equation about the **Ritter point**: the intersection of the lines of action of the other two cut members. These two have no moment, so only the force you are looking for remains in the equation.
5. If the other two members are parallel (there is no intersection), use the force equation perpendicular to them.

The Ritter point may lie far from the panel you have cut, even at a support or outside the truss (in Task 1 of the section “For the exam” it is at the support $L_0$); this does not change the calculation. Each force you are looking for comes from its own equation, so an error is not carried forward as it can be with the method of joints.

:::premisli
In a truss with horizontal top and bottom chords you cut the top chord, a diagonal and the bottom chord. Why can you not get the force in the diagonal from a single moment equation, and what do you do instead?
---
The chords are parallel and do not intersect, so there is no Ritter point for the diagonal. You use the vertical force equation $\sum F_y = 0$: the chords are horizontal and do not appear in it, so only the vertical component of the diagonal remains.
:::

## Rešeni primeri

### Example 1 (easier)

An electronic traffic sign hangs from a wall bracket made of two members. The upper member $AC$ is horizontal and $2.0\,\mathrm{m}$ long, the lower member $BC$ is inclined: $B$ is on the wall $1.5\,\mathrm{m}$ below $A$. Both members are pinned to the wall and to each other, and at joint $C$ hangs a sign with a weight of $6.0\,\mathrm{kN}$ (including its supporting frame). What are the forces in the members and are they tensile or compressive?

**Podatki:** $A(0, 0)$, $B(0, -1.5)$, $C(2.0, 0)$ in metres; $F = 6.0\,\mathrm{kN}$ downwards at $C$
**Iščemo:** $S_{AC}$, $S_{BC}$

:::formula
joint $C$: $\sum F_x = 0$, $\sum F_y = 0$; direction of a member $(x_j - x_i,\ y_j - y_i)/l_{ij}$
:::

**Rešitev:**

1. Joint $C$ has only two unknowns, so there is no need to calculate the reactions first.
2. Directions from $C$ towards the other end: towards $A$ it is $(-1, 0)$; towards $B$ it is $(-2.0, -1.5)/2.5 = (-0.8, -0.6)$, because $l_{BC} = \sqrt{2.0^2 + 1.5^2}\,\mathrm{m} = 2.5\,\mathrm{m}$.
3. Vertically: $-6.0 - 0.6\,S_{BC} = 0$, so $S_{BC} = -10\,\mathrm{kN}$.
4. Horizontally: $-S_{AC} - 0.8\,S_{BC} = 0$, so $S_{AC} = -0.8 \cdot (-10)\,\mathrm{kN} = 8.0\,\mathrm{kN}$.
5. Answer: the upper member is in tension with $8.0\,\mathrm{kN}$ (it pulls the joint towards the wall), the lower one is in compression with $10\,\mathrm{kN}$ (it pushes the joint away from the wall). Both forces are larger than the weight of the sign because the lower member has a shallow inclination.

### Example 2

A Pratt truss has bottom joints $L_0(0, 0)$, $L_1(3, 0)$, $L_2(6, 0)$, $L_3(9, 0)$, $L_4(12, 0)$ and top joints $U_1(3, 4)$, $U_2(6, 4)$, $U_3(9, 4)$ (in metres). Members: bottom chord $L_0L_1$, $L_1L_2$, $L_2L_3$, $L_3L_4$; top chord $U_1U_2$, $U_2U_3$; end members $L_0U_1$ and $U_3L_4$; verticals $U_1L_1$, $U_2L_2$, $U_3L_3$; diagonals $U_1L_2$ and $U_3L_2$. There is a pinned support at $L_0$ and a roller support at $L_4$. A load of $12\,\mathrm{kN}$ hangs at each of the joints $L_1$, $L_2$, $L_3$. Check the static determinacy, find the zero-force member and calculate the forces in the left half.

:::risba skica
opis: A Pratt truss. The bottom chord has joints L0, L1, L2, L3, L4 spaced 3 m apart, the top chord has joints U1, U2, U3 at a height of 4 m above L1, L2, L3. The inclined end members are L0U1 and U3L4, the verticals U1L1, U2L2, U3L3, and the diagonals U1L2 and U3L2 meet at L2. There is a pinned support at L0 (a triangle on a hatched base) and a roller support at L4 (a triangle on rollers). A load of 12 kN hangs downwards at L1, L2 and L3.
območje: -1,9; -3,2 .. 13,9; 5,1
črta: 0; 0 -> 12; 0 | debelo
črta: 3; 4 -> 9; 4 | debelo
črta: 0; 0 -> 3; 4 | debelo
črta: 9; 4 -> 12; 0 | debelo
črta: 3; 4 -> 3; 0
črta: 6; 4 -> 6; 0
črta: 9; 4 -> 9; 0
črta: 3; 4 -> 6; 0
črta: 9; 4 -> 6; 0
lik: 0; 0 -> -0,55; -0,9 -> 0,55; -0,9
črta: -0,9; -0,9 -> 0,9; -0,9 | debelo
črta: -0,6; -0,9 -> -0,9; -1,3 | siva
črta: -0,1; -0,9 -> -0,4; -1,3 | siva
črta: 0,4; -0,9 -> 0,1; -1,3 | siva
črta: 0,9; -0,9 -> 0,6; -1,3 | siva
lik: 12; 0 -> 11,45; -0,7 -> 12,55; -0,7
krog: 11,7; -0,9 | 0,2
krog: 12,3; -0,9 | 0,2
črta: 11,1; -1,1 -> 12,9; -1,1 | debelo
puščica: 3; 0 -> 3; -1,7 | | | oranžna
puščica: 6; 0 -> 6; -1,7 | | | oranžna
puščica: 9; 0 -> 9; -1,7 | | | oranžna
napis: 3; -1,8 | 12 kN | pod | oranžna
napis: 6; -1,8 | 12 kN | pod | oranžna
napis: 9; -1,8 | 12 kN | pod | oranžna
točka: 0; 0 | L_0 | levo
točka: 3; 0 | L_1 | pod desno
točka: 6; 0 | L_2 | pod desno
točka: 9; 0 | L_3 | pod desno
točka: 12; 0 | L_4 | desno
točka: 3; 4 | U_1 | nad levo
točka: 6; 4 | U_2 | nad levo
točka: 9; 4 | U_3 | nad desno
:::

The panels are $3\,\mathrm{m}$ wide and $4\,\mathrm{m}$ high; the triangle on a hatched base is the pinned support, the triangle on rollers is the roller support, and the loads hang at the bottom joints.

**Podatki:** coordinates of the joints and the members as above; $F = 12\,\mathrm{kN}$ downwards at $L_1$, $L_2$, $L_3$; supports $L_0$ (pinned), $L_4$ (roller)
**Iščemo:** $2v = p + r$?, zero-force members, $S_{L_0U_1}$, $S_{L_0L_1}$, $S_{U_1L_1}$, $S_{L_1L_2}$, $S_{U_1L_2}$, $S_{U_1U_2}$

:::formula
$2v = p + r$; joint: $\sum F_x = 0$, $\sum F_y = 0$; three-member rule for a zero-force member
:::

**Rešitev:**

1. Counting: $v = 8$, $p = 4 + 2 + 2 + 3 + 2 = 13$, $r = 3$; $2 \cdot 8 = 16 = 13 + 3$. ✓ The truss is made of triangles, so it is rigid.
2. Reactions (symmetry): $A_y = B = 36/2\,\mathrm{kN} = 18\,\mathrm{kN}$, $A_x = 0$.
3. Zero-force member: at joint $U_2$ there is no load, members $U_1U_2$ and $U_2U_3$ lie on the same line, and the third is $U_2L_2$. So $S_{U_2L_2} = 0$.
4. Joint $L_0$ (two unknowns). The direction $L_0 \to U_1$ is $(3, 4)/5 = (0.6, 0.8)$. Vertically: $18 + 0.8\,S_{L_0U_1} = 0$, so $S_{L_0U_1} = -22.5\,\mathrm{kN}$. Horizontally: $S_{L_0L_1} + 0.6 \cdot (-22.5) = 0$, so $S_{L_0L_1} = 13.5\,\mathrm{kN}$.
5. Joint $L_1$: the bottom chord members are on the same line, so $S_{L_1L_2} = S_{L_0L_1} = 13.5\,\mathrm{kN}$; vertically $S_{U_1L_1} - 12 = 0$, so $S_{U_1L_1} = 12\,\mathrm{kN}$ (tension: the vertical hangs the load from the top joint).
6. Joint $U_1$: the directions are towards $L_0$ $(-0.6, -0.8)$, towards $L_1$ $(0, -1)$, towards $U_2$ $(1, 0)$, towards $L_2$ $(0.6, -0.8)$. Vertically: $-0.8 \cdot (-22.5) - 12 - 0.8\,S_{U_1L_2} = 0$, so $S_{U_1L_2} = 6/0.8\,\mathrm{kN} = 7.5\,\mathrm{kN}$.
7. Horizontally at $U_1$: $-0.6 \cdot (-22.5) + S_{U_1U_2} + 0.6 \cdot 7.5 = 0$, so $S_{U_1U_2} = -(13.5 + 4.5)\,\mathrm{kN} = -18\,\mathrm{kN}$.
8. Check at $L_2$: the vertical is a zero-force member, so vertically the two diagonals must carry the load of $12\,\mathrm{kN}$: $2 \cdot 0.8 \cdot 7.5 = 12\,\mathrm{kN}$. ✓
9. Answer: $S_{L_0U_1} = -22.5\,\mathrm{kN}$ (compression), $S_{L_0L_1} = S_{L_1L_2} = 13.5\,\mathrm{kN}$ (tension), $S_{U_1L_1} = 12\,\mathrm{kN}$ (tension), $S_{U_1L_2} = 7.5\,\mathrm{kN}$ (tension), $S_{U_1U_2} = -18\,\mathrm{kN}$ (compression), $S_{U_2L_2} = 0$. The right half is a mirror image. In a Pratt truss under a vertical load the diagonals are in tension and the top chord is in compression.

### Example 3 (harder)

The same Pratt truss as in Example 2 is now loaded asymmetrically: $20\,\mathrm{kN}$ hangs at $L_1$, $10\,\mathrm{kN}$ acts downwards at $U_3$, and at $U_1$ a wind force of $6.0\,\mathrm{kN}$ acts horizontally to the right. Use the method of sections to find the forces in members $U_1U_2$, $U_1L_2$ and $L_1L_2$. Check the result with a force equation and find out whether there are any zero-force members.

**Podatki:** geometry as in Example 2; $F_1 = 20\,\mathrm{kN}$ downwards at $L_1(3, 0)$; $F_2 = 10\,\mathrm{kN}$ downwards at $U_3(9, 4)$; $H = 6.0\,\mathrm{kN}$ in the $+x$ direction at $U_1(3, 4)$
**Iščemo:** reactions, $S_{U_1U_2}$, $S_{U_1L_2}$, $S_{L_1L_2}$, zero-force members

:::formula
reactions: $\sum M_{L_0} = 0$, $\sum F_x = 0$, $\sum F_y = 0$; section through three members; $M = xF_y - yF_x$ about the Ritter point; check $\sum F_x = 0$
:::

**Rešitev:**

1. Reactions: $\sum M_{L_0} = 0$ gives $12\,B - 20 \cdot 3 - 10 \cdot 9 - 6.0 \cdot 4 = 0$ (the wind has a moment arm of $4\,\mathrm{m}$ and turns clockwise), so $B = 174/12\,\mathrm{kN} = 14.5\,\mathrm{kN}$. Then $A_y = 30 - 14.5 = 15.5\,\mathrm{kN}$ and $A_x = -6.0\,\mathrm{kN}$.
2. The section through the second panel ($3 < x < 6$) cuts $U_1U_2$, $U_1L_2$ and $L_1L_2$. We look at the left part ($L_0$, $L_1$, $U_1$); we draw the forces of the cut members pointing away from the left part.
3. **Top chord.** The Ritter point is the intersection of the diagonal and the bottom chord, joint $L_2(6, 0)$. Moments about $L_2$: the reaction $A_y$ has a moment arm of $6\,\mathrm{m}$ and gives $-6 \cdot 15.5 = -93\,\mathrm{kN\,m}$; the load at $L_1$ gives $+3 \cdot 20 = 60\,\mathrm{kN\,m}$; the wind at $U_1$ gives $-4 \cdot 6.0 = -24\,\mathrm{kN\,m}$; the force $S_{U_1U_2}$ in the $+x$ direction at a height of $4\,\mathrm{m}$ gives $-4\,S_{U_1U_2}$.
4. $-93 + 60 - 24 - 4\,S_{U_1U_2} = 0$, so $S_{U_1U_2} = -57/4\,\mathrm{kN} = -14.25\,\mathrm{kN}$ (compression).
5. **Bottom chord.** The Ritter point is the intersection of the top chord and the diagonal, joint $U_1(3, 4)$. About $U_1$: $A_y$ with a moment arm of $3\,\mathrm{m}$ gives $-3 \cdot 15.5 = -46.5\,\mathrm{kN\,m}$; $A_x = -6.0\,\mathrm{kN}$ at $4\,\mathrm{m}$ below $U_1$ gives $-(-4)(-6.0) = -24\,\mathrm{kN\,m}$; the load at $L_1$ lies vertically below $U_1$ and has no moment; $S_{L_1L_2}$ in the $+x$ direction, $4\,\mathrm{m}$ below $U_1$, gives $+4\,S_{L_1L_2}$.
6. $-46.5 - 24 + 4\,S_{L_1L_2} = 0$, so $S_{L_1L_2} = 70.5/4\,\mathrm{kN} \approx 17.63\,\mathrm{kN}$ (tension).
7. **Diagonal.** The chords are parallel and there is no Ritter point; we use $\sum F_y = 0$ for the left part. The diagonal points from $U_1$ towards $L_2$, direction $(0.6, -0.8)$: $15.5 - 20 - 0.8\,S_{U_1L_2} = 0$, so $S_{U_1L_2} = -4.5/0.8\,\mathrm{kN} \approx -5.63\,\mathrm{kN}$ (compression).
8. Check $\sum F_x = 0$ for the left part: $-6.0 + 6.0 - 14.25 + 17.63 + 0.6 \cdot (-5.63) \approx 0$. ✓
9. Zero-force members: at joint $L_3$ there is no load, $L_2L_3$ and $L_3L_4$ are on the same line, so $S_{U_3L_3} = 0$. At $U_2$ there is no load, so $S_{U_2L_2} = 0$ as well.
10. Answer: $S_{U_1U_2} = -14.25\,\mathrm{kN}$ (compression), $S_{L_1L_2} \approx 17.6\,\mathrm{kN}$ (tension), $S_{U_1L_2} \approx -5.63\,\mathrm{kN}$ (compression); the verticals $U_2L_2$ and $U_3L_3$ are zero-force members. The diagonal that was in tension in Example 2 is in compression under this load, so it must also be checked for buckling.

### Example 4: your turn

A roof triangle has $A(0, 0)$ (pinned support), $B(6, 0)$ (roller) and the apex $C(3, 4)$, in metres. At $C$ act a weight of $12\,\mathrm{kN}$ downwards and a wind force of $4.0\,\mathrm{kN}$ horizontally to the right. Find the forces in all three members.

**Podatki:** $A(0, 0)$, $B(6, 0)$, $C(3, 4)$; at $C$: $F_y = -12\,\mathrm{kN}$, $F_x = 4.0\,\mathrm{kN}$
**Iščemo:** $S_{AB}$, $S_{AC}$, $S_{BC}$

:::formula
reactions from $\sum M_A = 0$; joints $B$ and $A$: $\sum F_x = 0$, $\sum F_y = 0$
:::

**Rešitev:**

1. Reactions: $6\,B - 12 \cdot 3 - 4.0 \cdot 4 = 0$, so $B = 52/6\,\mathrm{kN} \approx 8.67\,\mathrm{kN}$; $A_y = 12 - 8.67 \approx 3.33\,\mathrm{kN}$; $A_x = -4.0\,\mathrm{kN}$.
2. Joint $B$: the direction towards $C$ is $(-3, 4)/5 = (-0.6, 0.8)$. Vertically: $8.67 + 0.8\,S_{BC} = 0$, so $S_{BC} \approx -10.83\,\mathrm{kN}$. Horizontally: $-S_{AB} - 0.6\,S_{BC} = 0$, so $S_{AB} = 6.5\,\mathrm{kN}$.
3. Your turn: at joint $A$ calculate $S_{AC}$ and check the result with the other equation.

:::premisli
What is $S_{AC}$, and does the horizontal equation at $A$ work out?
---
The direction $A \to C$ is $(0.6, 0.8)$. Vertically: $3.33 + 0.8\,S_{AC} = 0$, so $S_{AC} \approx -4.17\,\mathrm{kN}$ (compression). Horizontally: $-4.0 + 6.5 + 0.6 \cdot (-4.17) \approx 0$. ✓ Because of the wind, the compression in the member on the leeward side ($BC$) is more than twice that in $AC$.
:::

## Pogoste napake

- **Member force in the wrong direction.** A student draws the force towards the joint at one joint and away from it at another, and gets opposite signs for the same member. Correction: at every joint draw the force pointing away from the joint; the sign is then a property of the member.
- **A zero-force member that is not one.** The three-member rule holds only for an unloaded joint. In Example 2 the vertical $U_1L_1$ is not a zero-force member, because a load hangs at $L_1$.
- **A section through four members.** You cannot get four unknowns from three equations. Choose the section so that it cuts at most three members with an unknown force.
- **The wrong Ritter point.** The moment is taken about the intersection of the other two cut members, not about an end of the member you are looking for. If you take the wrong point, two unknowns remain in the equation.
- **A zero-force member is superfluous.** It is a zero-force member only under this load. Under wind, snow or a shifted load it carries a force, and it also shortens the buckling length of the compression members.

## Povzetek

- Ideal truss: straight members, pinned joints, forces only at the joints; every member is a two-force member with an axial force $S$ ($S > 0$ tension, $S < 0$ compression).
- Static determinacy: $2v = p + r$ (a necessary condition); a simple truss made of triangles is rigid.
- Method of joints: start at a joint with two unknowns, $\sum F_x = 0$, $\sum F_y = 0$, draw the forces pointing away from the joint.
- Zero-force members: two non-collinear members at an unloaded joint; the third member next to two collinear ones at an unloaded joint.
- Method of sections: cut at most three members, moment about the Ritter point (the intersection of the other two); with parallel chords, a force equation.

## Za izpit

You must be able to state:

- the assumptions of an ideal truss and the proof that a member is a two-force member;
- the condition $2v = p + r$ with its derivation, and why it is not sufficient (an example of a geometrically unstable truss);
- the procedure of the method of joints and the rules for zero-force members, with reasons;
- the procedure of the method of sections, the concept of the Ritter point, and what you do when the chords are parallel.

### Task 1

The truss of a monopitch roof has bottom joints $L_0(0, 0)$, $L_1(3, 0)$, $L_2(6, 0)$, $L_3(9, 0)$ and top joints $U_1(3, 1)$, $U_2(6, 2)$, $U_3(9, 3)$ in metres; the top chord lies on the line $y = x/3$ through $L_0$. Members: bottom chord $L_0L_1$, $L_1L_2$, $L_2L_3$; top chord $L_0U_1$, $U_1U_2$, $U_2U_3$; verticals $L_1U_1$, $L_2U_2$, $L_3U_3$; diagonals $U_1L_2$ and $U_2L_3$. Supports: $L_0$ pinned, $L_3$ roller. A force of $6.0\,\mathrm{kN}$ acts downwards at each of $U_1$, $U_2$ and $U_3$. Check the static determinacy and use the method of sections to find the forces in $U_1U_2$, $U_1L_2$ and $L_1L_2$.

**Rešitev:**

1. Counting: $v = 7$, $p = 3 + 3 + 3 + 2 = 11$, $r = 3$; $14 = 11 + 3$. ✓
2. Reactions: $9\,B - 6.0 \cdot (3 + 6 + 9) = 0$, so $B = 12\,\mathrm{kN}$; $A_y = 18 - 12 = 6.0\,\mathrm{kN}$; $A_x = 0$.
3. The section between $x = 3$ and $x = 6$ cuts $U_1U_2$, $U_1L_2$ and $L_1L_2$; we look at the left part ($L_0$, $L_1$, $U_1$).
4. **$L_1L_2$:** the Ritter point is $U_1(3, 1)$, where the top chord and the diagonal intersect. $A_y$ gives $-3 \cdot 6.0 = -18\,\mathrm{kN\,m}$, the load at $U_1$ has no moment, $S_{L_1L_2}$ in the $+x$ direction, $1\,\mathrm{m}$ below $U_1$, gives $+1 \cdot S_{L_1L_2}$. So $S_{L_1L_2} = 18\,\mathrm{kN}$ (tension).
5. **$U_1U_2$:** the Ritter point is $L_2(6, 0)$. The direction $U_1 \to U_2$ is $(3, 1)/\sqrt{10} \approx (0.949, 0.316)$. About $L_2$: $A_y$ gives $-6 \cdot 6.0 = -36\,\mathrm{kN\,m}$; the load at $U_1$ with a moment arm of $3\,\mathrm{m}$ gives $+18\,\mathrm{kN\,m}$; the force $S_{U_1U_2}$ at $U_1$ (relative position $(-3, 1)$) gives $(-3)(0.316\,S) - (1)(0.949\,S) \approx -1.897\,S$.
6. $-36 + 18 - 1.897\,S_{U_1U_2} = 0$, so $S_{U_1U_2} \approx -9.49\,\mathrm{kN}$ (compression); exactly $-3\sqrt{10}\,\mathrm{kN}$.
7. **$U_1L_2$:** the top and bottom chords intersect at $L_0(0, 0)$; the Ritter point is outside the panel, at the support. The direction $U_1 \to L_2$ is $(3, -1)/\sqrt{10} \approx (0.949, -0.316)$. About $L_0$: the reaction and both chords have no moment; the load at $U_1(3, 1)$ gives $3 \cdot (-6.0) = -18\,\mathrm{kN\,m}$; the diagonal gives $3(-0.316\,S) - 1(0.949\,S) \approx -1.897\,S$.
8. $-18 - 1.897\,S_{U_1L_2} = 0$, so $S_{U_1L_2} \approx -9.49\,\mathrm{kN}$ (compression).
9. Check $\sum F_x = 0$ on the left part: $0.949 \cdot (-9.49) + 0.949 \cdot (-9.49) + 18 \approx -9.0 - 9.0 + 18 = 0$. ✓ Check $\sum F_y = 0$: $6.0 - 6.0 + 0.316 \cdot (-9.49) - 0.316 \cdot (-9.49) = 0$. ✓
10. Answer: $S_{L_1L_2} = 18\,\mathrm{kN}$ (tension), $S_{U_1U_2} \approx -9.49\,\mathrm{kN}$ (compression), $S_{U_1L_2} \approx -9.49\,\mathrm{kN}$ (compression).

### Task 2

State precisely the assumptions of an ideal truss and prove that every member is a two-force member. Derive the necessary condition for the static determinacy of a plane truss and show with an example that it is not sufficient. Justify both rules for zero-force members.

**Rešitev:**

1. Assumptions: straight members; frictionless pinned joints; all external forces at the joints; self-weight neglected or transferred to the joints.
2. Two-force member: only the forces at the ends act on the member. From $\sum\vec{F} = 0$ they are equal and opposite; from $\sum M = 0$ about one end, the line of action of the other force passes through this end, that is, along the axis of the member.
3. Condition: each joint gives two independent equilibrium equations, $2v$ in total; the unknowns are $p$ axial forces and $r$ reactions. A unique solution requires $2v = p + r$.
4. It is not sufficient: a truss with two rectangular panels ($v = 6$: three bottom and three top joints; members: $2$ in the top chord, $2$ in the bottom chord, $3$ verticals) is given both diagonals in the left panel and none in the right one. Then $p = 9$, $r = 3$ and $2v = 12 = 9 + 3$, but the left panel is statically indeterminate to the first degree, while the right one is a mechanism (the rectangle can be skewed into a parallelogram). The count works out, the rigidity does not.
5. Two-member rule: an unloaded joint with two non-collinear members; place the $x$ axis along the first member, and in the equation $\sum F_y = 0$ only the component of the second one remains, so the second is zero; then from $\sum F_x = 0$ the first is zero too.
6. Three-member rule: the $x$ axis along the collinear members; only the third one appears in $\sum F_y = 0$, so it is zero.

### Task 3

For the Pratt truss from Example 2, answer with reasons and without calculating all the forces: (a) which members are zero-force members if a single force of $10\,\mathrm{kN}$ acts downwards at $U_2$; (b) whether the sign of the force in the diagonal $U_1L_2$ changes if you move the same force to $L_2$; (c) what happens to the forces in all the members if the load in (a) reverses its direction (wind suction).

**Rešitev:**

1. (a) Joint $L_1$ is unloaded, $L_0L_1$ and $L_1L_2$ are collinear, so $S_{U_1L_1} = 0$; similarly at $L_3$: $S_{U_3L_3} = 0$.
2. There is now a load at $U_2$, so the three-member rule for $U_2L_2$ does not apply. At $L_2$ the members $L_1L_2$, $L_2L_3$ (collinear) and $U_2L_2$, $U_1L_2$ and $U_3L_2$ meet; the joint is unloaded, but it has three non-collinear members, so nothing follows from the rule.
3. (b) The reactions are $5\,\mathrm{kN}$ whether the force is at $U_2$ or at $L_2$. From $\sum F_y = 0$ on the left part of the section through the second panel: $5 - 0.8\,S_{U_1L_2} = 0$, so $S_{U_1L_2} = 6.25\,\mathrm{kN}$ in both cases; the sign does not change.
4. (c) The equilibrium equations are linear in the load, so all the forces change sign: members in tension go into compression and vice versa. Slender members that were designed only for tension must be checked for buckling.

## Drugače: Z analogijo

Imagine a truss as a team carrying a heavy wardrobe down the stairs: each carrier can only **pull or push along their own arm**, and cannot transmit a force across it. The load is shared so that each “pair of arms” (a member) is in equilibrium at both ends.

- A joint is like a knot in a fishing net: if you pull on one knot, the force is shared only among the strings that meet in it. That is why in the method of joints we look at one joint at a time.
- A section is as if you cut the net with scissors and held the cut strings in your hands: the force you feel in each hand is the force in that string.
- A zero-force member is like a person in the team who only holds the door open: on this route they carry nothing, but on another route the wardrobe falls without them.

The difference from a net: a string can carry only tension, a member can carry compression too. That is why trusses can be rigid and a net cannot.

## Drugače: Bolj natančno

**Matrix form.** We write the equations of all the joints as a linear system $\mathbf{A}\,\mathbf{s} = -\mathbf{f}$: the vector $\mathbf{s}$ contains $p$ axial forces and $r$ reactions, $\mathbf{f}$ the external forces at the joints ($2v$ components), and the matrix $\mathbf{A}$ the direction cosines of the members. The truss is statically determinate exactly when $\mathbf{A}$ is square ($2v = p + r$) and invertible ($\det\mathbf{A} \neq 0$). Geometric instability shows up as $\det\mathbf{A} = 0$ even though the count is correct. This is how structural analysis programs calculate trusses; the method of joints by hand is just solving this system step by step.

**Statically indeterminate trusses.** If $2v < p + r$, the system has infinitely many solutions, and the right one is the one in which the extensions of the members ($\Delta l = Sl/(EA)$, Hooke's law for a member) are compatible with the common displacements of the joints. This leads to the displacement method, the basis of the finite element method.

**Space trusses.** Power line towers and roof grids are space trusses: each joint gives three equations, the condition is $3v = p + r$, and for a rigidly supported body we need at least six reactions.

**Real joints.** Welded joints transmit moments as well, so secondary bending moments arise in the members. In slender members they are small; the standards for steel structures say when we may neglect them.

## Drugače: Uporaba v stroki

**Bridges and measurement.** On truss bridges strain gauges that measure the strain are glued to selected members. From the strain, using Hooke's law and the cross-section of the member, we calculate the axial force and compare it with the force that the method of sections gives for a known load (e.g. a test lorry). If the measurement and the calculation do not agree, a joint may be damaged or a member may have yielded. Continuous monitoring systems collect such data all the time and give a warning when there are deviations.

**Roofs and halls.** Roof trusses of timber or steel are often simple trusses made of triangles. The designer first finds the forces in the members for self-weight, snow and wind (including suction, which reverses the signs), and then sizes the compression members for buckling and the tension members for the strength of the cross-section and the connections. Zero-force members under one load combination are often critical under another.

**Power lines, cranes, scaffolding.** Power line towers and crane jibs are space trusses; they are calculated by programs using the matrix method, and the engineer checks selected members by hand with the method of sections. In scaffolding and temporary supports on a building site the diagonals provide the rigidity: scaffolding without diagonals is a mechanism and can be skewed like the square without a diagonal in the Explanation.

## Preveri se

? Which statement is not one of the assumptions of an ideal truss?
- The joints are pinned and frictionless.
~ This is one of the assumptions: a pin transmits no moment.
- External forces act only at the joints.
~ This is an assumption too; without it a member would not be a two-force member.
+ The members carry bending moments.
- The members are straight.
~ Straight members are an assumption; the force along the axis is then a force along the member.
> In an ideal truss the members carry only axial forces. Bending occurs only with real (rigid) joints or with loads between the joints.

? A wall bracket made of two members: the upper one horizontal, the lower one inclined at an angle to the horizontal such that $\sin\beta = 0.6$. A load of $9.0\,\mathrm{kN}$ hangs at the common joint. What is the force in the inclined member?
- $5.4\,\mathrm{kN}$
~ You multiplied the load by $\sin\beta$ instead of dividing it: the vertical component of the member force must equal the load.
+ $15\,\mathrm{kN}$ (compression)
- $12\,\mathrm{kN}$ (tension)
~ $12\,\mathrm{kN}$ is the force in the upper, horizontal member ($9.0 \cdot 0.8/0.6$). The lower member is in compression.
> Vertically: $0.6\,|S| = 9.0\,\mathrm{kN}$, so $|S| = 15\,\mathrm{kN}$. The lower member pushes the joint away from the wall, so it is in compression.

? A roof truss has been calculated for the weight of snow. In a storm the wind lifts the roof (suction) with the same distribution and magnitude. What happens to the forces in the members?
+ All the forces change sign; members in tension go into compression.
- The forces stay the same, because the truss does not change.
~ The forces depend on the load, not only on the geometry. When the load is reversed, the solution of the equations is reversed too.
- Only the reactions change, the members stay the same.
~ The reactions and the member forces are linked by the equilibrium of the joints: when the reactions are reversed under the reversed load, the member forces are reversed too.
> The equilibrium equations are linear, so a reversed load reverses all the forces. Slender members that were previously only in tension may buckle under compression.

? With the method of sections you are looking for the force in the bottom chord. You have cut the top chord, a diagonal and the bottom chord. Which step is wrong? (1) I calculate the reactions. (2) I draw the forces of the three cut members pointing away from the left part. (3) I write the moment equation about the left end of the bottom chord. (4) I calculate the force in the bottom chord from it.
- step 1
~ You need the reactions to know all the external forces on the left part; the step is correct.
- step 2
~ Drawing all the cut forces as tension (pointing away from the part) is the convention we use; the step is correct.
+ step 3
- step 4
~ This step would be correct if step 3 were correct.
> The moment equation must be written about the intersection of the top chord and the diagonal (the Ritter point). About the end of the bottom chord it is precisely the force you are looking for that has no moment, so it cannot be calculated from this equation.

? When inspecting some scaffolding, a structural engineer finds that one of the diagonals is a zero-force member under self-weight. A fitter suggests removing it to save material. What is correct?
- He is right: the member carries nothing, so it is not needed.
~ It is a zero-force member only under this load. Under wind, an uneven load or a jolt from a worker it carries a force.
- It can be removed if it is replaced by a stronger neighbouring member.
~ A neighbouring member does not take over a force in a different direction; besides, the determinacy may change and the truss may become a mechanism.
+ It must not be removed: under other loads it carries a force, maintains the geometry and shortens the buckling length of the compression members.
> Being a zero-force member is a property of the pair “truss + load”, not of the member itself. Without it the truss may become movable or a compression member may buckle.

:::simboli
S | axial force in a member | | kN | positive means tension
S_{AB}, S_{AC}, S_{BC} | axial forces in the members of the triangle | | kN
S_{U_1L_2} | force in the diagonal $U_1L_2$ | | kN
S_{U_1U_2} | force in the top chord | | kN
S_{L_1L_2} | force in the bottom chord | | kN
v | number of joints | | –
p | number of members | | –
r | number of reactions | | –
x_i, y_i | coordinates of joint i | | m
x_j, y_j | coordinates of joint j | | m
l_{ij} | length of the member between joints i and j | l_{ij} = \sqrt{(x_j - x_i)^2 + (y_j - y_i)^2} | m
A_x, A_y | reactions of the pinned support | | kN
B | reaction of the roller support | | kN
F | force (load) at a joint | | kN
F_x, F_y | components of the force at a joint | | kN
F_1, F_2 | loads in Example 3 | | kN
H | horizontal wind force | | kN
M | moment about the Ritter point | M = xF_y - yF_x | kN\,m
x, y | position of the point of application relative to the Ritter point | | m
M_{L_0} | moment about the support $L_0$ | | kN\,m
A, C | labels of the joints of the triangle | | –
:::
