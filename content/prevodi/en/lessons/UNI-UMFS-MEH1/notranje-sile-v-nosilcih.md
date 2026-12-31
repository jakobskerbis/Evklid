---
izvirnik: bd697daaf799
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A dental bridge replaces a missing tooth. At both ends it rests on the neighbouring teeth, and when you bite, food presses on it somewhere in between. When a bridge cracks, the crack usually starts on the lower side, which is stretched during biting.

Another picture: two rescuers are carrying a patient on a stretcher. Each holds one end of the pole, and the patient's weight presses on the middle. If the pole is too weak, it bends and breaks in the middle, not at the rescuers' hands.

A bridge and a stretcher look very different, but they hide the same question. **What happens inside the beam** between the supports, and where is it most heavily loaded? The equilibrium of the whole body gives only the reactions at the supports. To dimension a bone, an implant or a pole, however, you need to know what forces and moments act in every cross-section. These are the **internal forces**.

## Razlaga

**1. The imaginary cut.** In our mind we cut the beam at the position $x$. The left part would not be in equilibrium on its own: a reaction acts on it and perhaps part of the load. The right part holds it across the cross-section. We replace the effect of the right part with three internal quantities:

- the **axial force** $N$ acts along the axis of the beam; it is positive when it *pulls* on the cross-section (tension), negative when it compresses it;
- the **shear force** $T$ acts perpendicular to the axis, in the plane of the cross-section (in some books it is denoted by $Q$);
- the **bending moment** $M$ tends to bend the beam at the cross-section.

Because both parts are in equilibrium, we can calculate these quantities from either part. We choose the one on which fewer forces act.

**2. Sign convention.** We look at the left part. $T$ is positive when the sum of the vertical external forces on the left part is directed **upwards**. $M$ is positive when the beam sags downwards like a smile: the lower fibres are stretched, the upper ones compressed. This is the case for the stretcher with the patient, so $M > 0$ there.

**3. A picture of one load.** A physiotherapy parallel bar is a pole of length $2\,\text{m}$, supported at both ends ($A$ on the left, $B$ on the right). A patient leans on it with a force of $600\,\text{N}$ at a distance of $0.5\,\text{m}$ from $A$. From the equilibrium of the whole pole we get the reactions $450\,\text{N}$ at $A$ and $150\,\text{N}$ at $B$ (moments about $B$: $A \cdot 2 = 600 \cdot 1.5$). Now we cut at several positions and each time add up only the forces to the left of the cut:

| $x$ [m] | $T$ [N] | $M$ [N·m] |
|---|---|---|
| 0 | 450 | 0 |
| 0.5 | 450 / −150 | 225 |
| 1.0 | −150 | 150 |
| 1.5 | −150 | 75 |
| 2.0 | −150 | 0 |

At $x = 0.5\,\text{m}$ the values just to the left and just to the right of the force are given. From the table we draw the **internal force diagrams**. Below the pole draw a horizontal axis and plot the values above it:

- **The $T$ diagram** is a step: from $A$ to the load it is a flat line at the height $+450$, under the force it drops by exactly $600$ to $-150$ and stays there as far as $B$.
- **The $M$ diagram** consists of two line segments: from $0$ at $A$ it rises to the peak $225\,\text{N·m}$ under the force, then falls uniformly to $0$ at $B$. Under the force it has a sharp peak, not a jump.

:::premisli
In the $M$ diagram the left side is steep and the right side is gentle. From which column of the table can you read by how much $M$ changes per metre?
---
From the $T$ column. To the left of the force $T = 450\,\text{N}$ and $M$ increases by $450\,\text{N·m}$ per metre ($225$ over $0.5\,\text{m}$). To the right $T = -150\,\text{N}$ and $M$ decreases by $150\,\text{N·m}$ per metre. The gradient of the $M$ diagram is simply the shear force.
:::

**4. Distributed load.** A patient lying on a stretcher does not press at a single point but along its length. We describe this with a **distributed load** $q$ in $\text{N/m}$. Now $T$ changes continuously: each metre to the right subtracts $q$. The $T$ diagram is an inclined line, and the $M$ diagram is a parabola with its vertex where $T$ crosses zero.

**5. The cantilever.** A beam that is fixed at one end and free at the other (an arm on a wall, an outstretched finger) is called a **cantilever**. All the reactions, the force and the moment, are at the fixed end. Under load a cantilever bends like a sad face: the upper fibres are stretched, so $M$ is negative.

:::premisli
We load a cantilever with a force at its free end. Where would you expect it to break, and why not under the force?
---
At the fixed end. The moment at a cross-section is the force times the lever arm to that cross-section. Under the force the lever arm is zero, while at the fixed end it is longest, equal to the length of the cantilever. So $|M|$ is greatest at the fixed end; $|T|$ is equal to the force along the whole cantilever.
:::

**6. Axial force.** If the load has a horizontal component, it must be carried by the pinned (immovable) support. The part of the beam between this support and the load is then in tension or compression. The $N$ diagram is often just a rectangle over part of the beam.

**7. Symbols.** Only now let us write down what we have been reading from the pictures. If we add up the forces to the left of the cut:

$$T(x) = \sum F_{\uparrow} - \sum F_{\downarrow}$$

$$M(x) = \sum F_i \, (x - x_i)$$

Here $F_i$ counts as positive upwards, and $x_i$ is its point of application. For every short piece of the beam two relations hold (we have already read the second from the table):

$$\frac{\mathrm{d}T}{\mathrm{d}x} = -q, \qquad \frac{\mathrm{d}M}{\mathrm{d}x} = T$$

Consequences for drawing: where $q = 0$, $T$ is constant and $M$ is linear; a point force makes a jump in $T$ and a kink in $M$; the greatest $M$ is where $T$ passes from a positive to a negative value.

## Rešeni primeri

### Example 1 (easier): a stretcher with a point load

A stretcher pole of length $2\,\text{m}$ is supported at both ends. A force of $800\,\text{N}$ presses on it in the middle. What are the shear force and the maximum bending moment?

**Podatki:** $L = 2\,\text{m}$, $F = 800\,\text{N}$ at $x = 1\,\text{m}$, supports at the ends
**Iščemo:** $T(x)$ and $M_{\max}$

:::formula
$A_y = B_y = \dfrac{F}{2}$, $\quad M_{\max} = A_y \cdot \dfrac{L}{2} = \dfrac{F L}{4}$
:::

**Rešitev:**

1. The load is in the middle, so by symmetry $A_y = B_y = \dfrac{800\,\text{N}}{2} = 400\,\text{N}$.
2. To the left of the middle there is only $A_y$ on the left part, so $T = 400\,\text{N}$; to the right the downward force is added: $T = 400 - 800 = -400\,\text{N}$.
3. Under the force $T$ passes from a positive to a negative value, so the moment is greatest there.
4. $M_{\max} = 400\,\text{N} \cdot 1\,\text{m} = 400\,\text{N·m}$.
5. Answer: the shear force is $\pm 400\,\text{N}$, and the maximum bending moment $400\,\text{N·m}$ acts in the middle of the pole.

### Example 2: an infusion arm

A horizontal arm of length $0.5\,\text{m}$ is fixed to a wall. An infusion bag with a weight of $15\,\text{N}$ hangs at the free end. The arm's own weight is uniformly distributed, $q = 20\,\text{N/m}$. What are $T$ and $M$ at the fixed end and in the middle of the arm?

**Podatki:** $L = 0.5\,\text{m}$, $F = 15\,\text{N}$ at the free end, $q = 20\,\text{N/m}$
**Iščemo:** $T$ and $M$ at the fixed end ($x = 0.5\,\text{m}$) and in the middle ($x = 0.25\,\text{m}$)

:::formula
The $x$ axis runs from the free end: $T(x) = -F - q x$, $\quad M(x) = -F x - \dfrac{q x^2}{2}$
:::

**Rešitev:**

1. We choose the part between the free end and the cut, because there are no reactions on it. On it act $F$ and the part of the distributed weight $q x$ with its point of application at $x/2$.
2. At the fixed end: $T = -15 - 20 \cdot 0.5 = -25\,\text{N}$.
3. At the fixed end: $M = -15 \cdot 0.5 - 20 \cdot 0.5^2 / 2 = -10\,\text{N·m}$.
4. In the middle: $T = -15 - 20 \cdot 0.25 = -20\,\text{N}$ and $M = -15 \cdot 0.25 - 20 \cdot 0.25^2 / 2 = -4.375\,\text{N·m}$.
5. The minus sign means that the upper fibres are stretched.
6. Answer: at the fixed end $|T| = 25\,\text{N}$ and $|M| = 10\,\text{N·m}$; in the middle $|T| = 20\,\text{N}$ and $|M| \approx 4.4\,\text{N·m}$. The moment in the middle is less than half the moment at the fixed end because the diagram is a parabola.

### Example 3 (harder): how much the pole can carry

A stretcher pole of length $2.0\,\text{m}$ is supported at its ends. The patient lies along the whole length, so the load is uniform. The pole can withstand a bending moment of at most $300\,\text{N·m}$. What is the greatest permissible load $q$, and what is the total force on the pole in that case?

**Podatki:** $L = 2.0\,\text{m}$, $M_{\mathrm{allow}} = 300\,\text{N·m}$, a uniform load along the whole length
**Iščemo:** $q_{\max}$ and the total force $F = q_{\max} L$

:::formula
$M_{\max} = \dfrac{q L^2}{8}$, so $q_{\max} = \dfrac{8 M_{\mathrm{allow}}}{L^2}$
:::

**Rešitev:**

1. The reactions are $\dfrac{qL}{2}$. In the middle $T = \dfrac{qL}{2} - q\dfrac{L}{2} = 0$, so the vertex of the parabola is there.
2. The moment in the middle: the reaction times $\dfrac{L}{2}$ minus half the load times $\dfrac{L}{4}$, which gives $\dfrac{qL^2}{4} - \dfrac{qL^2}{8} = \dfrac{qL^2}{8}$.
3. We rearrange the relation: $q_{\max} = \dfrac{8 \cdot 300}{2^2} = 600\,\text{N/m}$.
4. Total force: $F = 600 \cdot 2 = 1200\,\text{N}$.
5. Answer: the pole may carry at most $600\,\text{N/m}$, in total $1200\,\text{N}$, which is approximately the weight of $120\,\text{kg}$.

### Example 4: your turn – an inclined pull in traction

A horizontal pole above a bed has a length of $1.2\,\text{m}$. At $A$ it has a pinned support, at $B$ a roller support (only a vertical reaction). In the middle, a rope for stretching the leg pulls it with a force of $500\,\text{N}$ at an angle of $30°$ to the horizontal, obliquely downwards towards $B$. Find $N$ and $M_{\max}$.

**Podatki:** $L = 1.2\,\text{m}$, $F = 500\,\text{N}$, $\alpha = 30°$, point of application at $x = 0.6\,\text{m}$
**Iščemo:** the axial force $N$ in both halves and $M_{\max}$

:::formula
$F_x = F\cos\alpha$, $\quad F_y = F\sin\alpha$, $\quad M_{\max} = \dfrac{F_y L}{4}$
:::

**Rešitev:**

1. Components: $F_x = 500 \cdot \cos 30° \approx 433\,\text{N}$ towards $B$, $F_y = 500 \cdot \sin 30° = 250\,\text{N}$ downwards.
2. The horizontal component can be taken only by $A$: $A_x = 433\,\text{N}$, directed away from $B$.
3. In the left half the cut “pulls” the left piece to the right: $N = 433\,\text{N}$ (tension). To the right of the force there are no horizontal forces, so $N = 0$.
4. Vertically: $A_y = B_y = 125\,\text{N}$. Now calculate the maximum moment yourself.

:::premisli
What is $M_{\max}$, and where does it act?
---
In the middle, where $T$ jumps from $+125$ to $-125\,\text{N}$: $M_{\max} = 125\,\text{N} \cdot 0.6\,\text{m} = 75\,\text{N·m}$. The horizontal component has no effect on $M$ because it acts along the axis.
:::

## Pogoste napake

- **“A cantilever is most heavily loaded under the load.”** Under the force the lever arm to the cross-section is zero, so $M = 0$ there. The greatest $|M|$ is at the fixed end. Always ask: how long is the lever arm from the force to *this* cross-section?
- **A jump in the $M$ diagram under a point force.** A point force makes a jump in $T$, but in $M$ only a kink (a sharp peak). A jump in $M$ is caused only by an external point moment (a couple).
- **The whole distributed load at every cut.** Anyone who takes $qL$ with the lever arm $L/2$ regardless of the position of the cut gets $qL^2/2$ or $qL^2/4$ for a simply supported beam instead of $qL^2/8$. At a cut only the part of $q$ on the chosen side counts, with the lever arm to the centre of that part.
- **Forces from both sides of the cut at once.** If for $T$ you add up the forces to the left and to the right of the cut, you always get zero, because the whole beam is in equilibrium. Choose *one* part, and do not forget the reactions on it.
- **The axial force forgotten.** With an inclined load the horizontal component does not affect $M$, but it does stress the part of the beam as far as the pinned support. The $N$ diagram is part of the solution.

## Povzetek

- Internal forces at a cross-section: axial force $N$ (along the axis, tension positive), shear force $T$, bending moment $M$.
- We obtain them with an imaginary cut and the equilibrium of one part of the beam.
- Convention: $T > 0$ when the sum of the forces on the left part is upwards; $M > 0$ when the lower fibres are stretched.
- $\dfrac{\mathrm{d}T}{\mathrm{d}x} = -q$, $\dfrac{\mathrm{d}M}{\mathrm{d}x} = T$: a point force makes a jump in $T$ and a kink in $M$; a distributed load gives a linear $T$ and a parabolic $M$.
- $M$ is greatest where $T$ passes from a positive to a negative value; for a cantilever, at the fixed end.
- Simply supported beam: force in the middle $M_{\max} = FL/4$, uniform load $M_{\max} = qL^2/8$; cantilever with a force at the end $|M_{\max}| = FL$.

## Za izpit

You need to be able to explain:
- the definitions of the axial force $N$, the shear force $T$ and the bending moment $M$ at a cross-section, and the sign convention;
- the procedure of the imaginary cut: equilibrium of one part of the beam, forces from one side of the cut only, reactions included;
- the differential relations $\dfrac{\mathrm{d}T}{\mathrm{d}x} = -q$ and $\dfrac{\mathrm{d}M}{\mathrm{d}x} = T$, with their derivation from the equilibrium of a piece of length $\mathrm{d}x$;
- the rules for drawing the diagrams: a point force gives a jump in $T$ and a kink in $M$, a point moment a jump in $M$, a constant $q$ a linear $T$ and a parabolic $M$;
- why $M$ is extremal where $T$ changes sign, and where the greatest $|M|$ is for a cantilever;
- the values $M_{\max} = \dfrac{FL}{4}$, $\dfrac{qL^2}{8}$ and $|M_{\max}| = FL$, with their derivation.

### Task 1

A beam of length $5\,\text{m}$ has a pinned support at $A$ ($x = 0$) and a roller support at $B$ ($x = 4\,\text{m}$). The part from $B$ to the free end $C$ ($x = 5\,\text{m}$) is an overhang. A uniform load $q = 6\,\text{kN/m}$ acts between $A$ and $B$, and a downward force $F = 4\,\text{kN}$ acts at the free end $C$. (a) Find the reactions. (b) Write $T(x)$ and $M(x)$ in both spans. (c) Find the greatest positive and the greatest negative bending moment and their positions. (d) At which cross-section between the supports is $M = 0$?

**Rešitev:**

1. Moments about $A$: $B_y \cdot 4 = 6 \cdot 4 \cdot 2 + 4 \cdot 5 = 68\,\text{kN·m}$, so $B_y = 17\,\text{kN}$.
2. Vertical equilibrium: $A_y = 6 \cdot 4 + 4 - 17 = 11\,\text{kN}$. There are no horizontal forces, so $N = 0$.
3. Span $AB$ ($0 < x < 4\,\text{m}$), left part: $T(x) = 11 - 6x$ and $M(x) = 11x - 3x^2$ (in kN and kN·m, $x$ in m).
4. Span $BC$ ($4 < x < 5\,\text{m}$), right part, on which there is only $F$: $T = 4\,\text{kN}$ and $M(x) = -4\,(5 - x)$.
5. Check at $B$: just to the left $T = 11 - 6 \cdot 4 = -13\,\text{kN}$, and the jump by $B_y$ gives $-13 + 17 = 4\,\text{kN}$. The moment from the left: $M(4) = 11 \cdot 4 - 3 \cdot 4^2 = -4\,\text{kN·m}$, from the right $-4 \cdot 1 = -4\,\text{kN·m}$. They agree.
6. In span $AB$, $T = 0$ at $x = \dfrac{11}{6} \approx 1.83\,\text{m}$. There $M_{\max} = \dfrac{11^2}{2 \cdot 6} = \dfrac{121}{12} \approx 10.08\,\text{kN·m}$.
7. The greatest negative moment is above the support $B$, where $T$ jumps from $-13$ to $+4\,\text{kN}$: $M_B = -4\,\text{kN·m}$ (the upper fibres are stretched).
8. $M = 0$: $11x - 3x^2 = 0$ gives $x = \dfrac{11}{3} \approx 3.67\,\text{m}$ (besides $x = 0$).
9. Answer: $A_y = 11\,\text{kN}$, $B_y = 17\,\text{kN}$; $M_{\max} \approx 10.08\,\text{kN·m}$ at $x \approx 1.83\,\text{m}$, $M_B = -4\,\text{kN·m}$ above the support $B$; the moment changes sign at $x \approx 3.67\,\text{m}$. The $T$ diagram is a line from $+11$ to $-13\,\text{kN}$, then a constant $+4\,\text{kN}$; the $M$ diagram is a parabola on $AB$ and a line segment on the overhang.

### Task 2

Derive the relations between the load $q$, the shear force $T$ and the bending moment $M$. Then justify (a) why $M$ has an extremum where $T = 0$, and (b) why a point force makes a kink, not a jump, in the $M$ diagram.

**Rešitev:**

1. We cut out a piece of the beam of length $\mathrm{d}x$ without point forces. On the left cross-section act $T$ and $M$, on the right $T + \mathrm{d}T$ and $M + \mathrm{d}M$, and in between the load $q\,\mathrm{d}x$ downwards.
2. Vertical equilibrium: $T - q\,\mathrm{d}x - (T + \mathrm{d}T) = 0$, so $\dfrac{\mathrm{d}T}{\mathrm{d}x} = -q$.
3. Moment equilibrium about the right cross-section: $M + T\,\mathrm{d}x - q\,\mathrm{d}x \cdot \dfrac{\mathrm{d}x}{2} - (M + \mathrm{d}M) = 0$.
4. The term with $(\mathrm{d}x)^2$ is small of higher order and we neglect it: $\dfrac{\mathrm{d}M}{\mathrm{d}x} = T$. From this also $\dfrac{\mathrm{d}^2 M}{\mathrm{d}x^2} = -q$.
5. (a) The function $M(x)$ has an extremum where its derivative is zero, and the derivative is $T$. If $T$ passes from a positive to a negative value, $M$ first increases and then decreases: this is a maximum. For $q > 0$ (downwards) this is also confirmed by the second derivative $-q < 0$.
6. (b) A point force $F$ changes $T$ abruptly by $F$. Because $T$ is the gradient of the $M$ diagram, the gradient changes abruptly at this point: a kink appears. The value of $M$ itself cannot change, because the force $F$ has zero lever arm with respect to the cross-section right next to it. A jump in $M$ is produced only by an external point moment.
7. Conclusion: $q$, $T$ and $M$ are related by differentiation; we obtain the $T$ diagram by integrating $-q$ and the $M$ diagram by integrating $T$, adding a jump at every point force or point moment respectively.

### Task 3

For a simply supported beam of length $6\,\text{m}$ (supports $A$ at $x = 0$ and $B$ at $x = 6\,\text{m}$) you know the shear force diagram: from $A$ to $x = 2\,\text{m}$, $T = 8\,\text{kN}$; at $x = 2\,\text{m}$ it jumps to $2\,\text{kN}$, then falls linearly to $-10\,\text{kN}$ just before $B$. Find all the external forces on the beam, check the equilibrium, and calculate the maximum bending moment and its position.

**Rešitev:**

1. At $A$ the diagram starts at $8\,\text{kN}$: $A_y = 8\,\text{kN}$ upwards. At $B$, $T$ must return to zero: $B_y = 10\,\text{kN}$ upwards.
2. The jump at $x = 2\,\text{m}$: $8 - 2 = 6\,\text{kN}$, so a point force $F = 6\,\text{kN}$ downwards.
3. Between $2$ and $6\,\text{m}$, $T$ falls by $2 - (-10) = 12\,\text{kN}$ over $4\,\text{m}$. From $\dfrac{\mathrm{d}T}{\mathrm{d}x} = -q$ it follows that $q = \dfrac{12}{4} = 3\,\text{kN/m}$.
4. Equilibrium of forces: $8 + 10 = 18\,\text{kN}$ upwards and $6 + 3 \cdot 4 = 18\,\text{kN}$ downwards. Moments about $A$: $6 \cdot 2 + 12 \cdot 4 = 60\,\text{kN·m}$ and $10 \cdot 6 = 60\,\text{kN·m}$. They agree.
5. $M$ is the area under the $T$ diagram. Up to the force: $M(2) = 8 \cdot 2 = 16\,\text{kN·m}$.
6. To the right of the force $T(x) = 2 - 3\,(x - 2)$. Zero: $x = 2 + \dfrac{2}{3} \approx 2.67\,\text{m}$.
7. Up to the zero, $M$ increases by the area of the triangle $\dfrac{1}{2} \cdot 2 \cdot \dfrac{2}{3} = \dfrac{2}{3}\,\text{kN·m}$: $M_{\max} = 16 + \dfrac{2}{3} \approx 16.67\,\text{kN·m}$.
8. Check at $B$: from the zero to $B$ the area is $-\dfrac{1}{2} \cdot 10 \cdot \dfrac{10}{3} = -\dfrac{50}{3}\,\text{kN·m}$, so $M(6) = \dfrac{50}{3} - \dfrac{50}{3} = 0$, as it must be at a hinged support.
9. Answer: $A_y = 8\,\text{kN}$, $B_y = 10\,\text{kN}$, a force of $6\,\text{kN}$ at $x = 2\,\text{m}$ and $q = 3\,\text{kN/m}$ between $2$ and $6\,\text{m}$; $M_{\max} \approx 16.67\,\text{kN·m}$ at $x \approx 2.67\,\text{m}$, not under the point force.

## Drugače: Z analogijo

Imagine that you really cut the beam, and then two people hold the two pieces together again, each holding one, so that nothing moves. What do they have to do with their hands at the cut?

- If the pieces want to move apart, they must **pull** each other. This is the axial force $N$.
- If one piece wants to slide down past the other, the other person must **support** it upwards. This is the shear force $T$.
- If the pieces want to fold as if at a knee, their wrists must **twist** against the bending. This is the bending moment $M$.

A diagram is nothing more than a record of how hard they have to pull, support and twist as they move the cut from one end to the other. Where twisting would be hardest is where a real beam would break.

## Drugače: Uporaba v stroki

- **The shaft of a gear reducer.** A shaft between bearings is a simply supported beam, and a gear presses on it with a transverse force. The designer draws the $M$ diagram and determines the shaft diameter at the cross-section with the greatest moment. With a force of $4\,\text{kN}$ in the middle between bearings $0.3\,\text{m}$ apart, this is $M_{\max} = \dfrac{4000 \cdot 0.3}{4} = 300\,\text{N·m}$.
- **A robot arm and a cantilever crane.** An arm that holds a load of $500\,\text{N}$ at a lever arm of $1.2\,\text{m}$ is a cantilever with a moment of $500 \cdot 1.2 = 600\,\text{N·m}$ at the fixed end. This is why the cross-section of the arm is largest at the fixed end and tapers towards the gripper.
- **An overhead travelling crane.** The trolley with the load runs along a beam between two rails. The greatest moment occurs when the load is in the middle of the span, so the beam is checked for this position of the load.

## Drugače: Bolj natančno

Let us cut out a short piece of the beam of length $\mathrm{d}x$ without point forces. On the left act $T$ and $M$, on the right $T + \mathrm{d}T$ and $M + \mathrm{d}M$, and in between the load $q\,\mathrm{d}x$ downwards. Vertical equilibrium gives $T - q\,\mathrm{d}x - (T + \mathrm{d}T) = 0$, so $\mathrm{d}T/\mathrm{d}x = -q$. Moment equilibrium about the right end gives $M + T\,\mathrm{d}x - q\,\mathrm{d}x \cdot \mathrm{d}x/2 - (M + \mathrm{d}M) = 0$. We neglect the term with $(\mathrm{d}x)^2$ and obtain $\mathrm{d}M/\mathrm{d}x = T$. From this $\mathrm{d}^2 M/\mathrm{d}x^2 = -q$: for constant $q$, $M$ is a quadratic function, and the extremum is where $T = 0$.

## Preveri se

? In a cross-section of the femur, which is bent by the body's weight during walking, a bending moment $M$ acts. What does this quantity describe?
- The force that compresses the bone along its axis.
~ That is the axial force $N$. A moment is not a force along the axis but a tendency to bend.
+ The tendency of the bone to bend at this cross-section, with one side stretched and the other compressed.
- The force with which one part of the bone would slide past the other perpendicular to the axis.
~ That is the shear force $T$. A moment is measured in N·m, not in N.
> The bending moment at a cross-section describes bending: the fibres on one side are in tension, on the other in compression.

? Three beams have the same length $L$ and the same total load $F$: (a) a cantilever with a force at the end, (b) a simply supported beam with a force in the middle, (c) a simply supported beam with a uniform load. Order them by the greatest $|M|$, from the largest to the smallest.
- b > a > c
~ This is what you think if you believe a simply supported beam is more heavily loaded than a cantilever. A cantilever has the lever arm $L$, a simply supported beam only $L/2$ and also a reaction on each side.
+ a > b > c
- a > c > b
~ Distributing the load reduces the moment, it does not increase it: part of the load is closer to the supports. $qL^2/8 = FL/8$ is less than $FL/4$.
> (a) $FL$, (b) $FL/4$, (c) $FL/8$. Spreading the load along the length halves the moment compared with a force in the middle.

? On a simply supported beam we move a point force from the middle closer to the left support. What happens to the maximum bending moment?
- It stays the same because the force has not changed.
~ The moment depends not only on the force but also on the lever arms. As the force moves towards the support, the lever arm of the reaction shortens.
- It increases because the reaction at the left support is larger.
~ The reaction does increase, but the lever arm to the force shortens faster. The maximum moment is $F a b / L$, which is greatest for $a = b$.
+ It decreases.
> For a force at a distance $a$ from the left and $b$ from the right support, $M_{\max} = \dfrac{F a b}{L}$. The product $a b$ is greatest for $a = b = L/2$, so moving towards a support reduces the moment.

? A cantilever of length $0.6\,\text{m}$ has a force of $50\,\text{N}$ at its free end. What is $|M|$ at the fixed end?
- $15\,\text{N·m}$
~ This is $F L/2$, as if the lever arm were half the cantilever. For a point force at the end, the lever arm to the fixed end is the full length.
- $7.5\,\text{N·m}$
~ This is $FL/4$, the formula for a simply supported beam with a force in the middle, not for a cantilever.
+ $30\,\text{N·m}$
- $83.3\,\text{N·m}$
~ This is $F/L$. A moment is force *times* lever arm.
> $|M| = F L = 50\,\text{N} \cdot 0.6\,\text{m} = 30\,\text{N·m}$.

? A simply supported beam of length $3\,\text{m}$ carries a uniform load $q = 400\,\text{N/m}$. What is the maximum bending moment?
- $1800\,\text{N·m}$
~ This is $qL^2/2$: you took the whole load $qL$ with the lever arm $L/2$ and forgot the reaction.
- $900\,\text{N·m}$
~ This is $qL^2/4$: you took into account only the reaction $qL/2$ with the lever arm $L/2$ and forgot to subtract the moment of the load to the left of the middle.
+ $450\,\text{N·m}$
- $600\,\text{N·m}$
~ This is the reaction $qL/2$ in newtons, not a moment.
> $M_{\max} = \dfrac{qL^2}{8} = \dfrac{400 \cdot 3^2}{8} = 450\,\text{N·m}$, in the middle, where $T = 0$.

:::simboli
N | axial force | | N | tension positive
T | shear force | \frac{\mathrm{d}M}{\mathrm{d}x} = T | N | in some books $Q$
M | bending moment | M(x) = \sum F_i (x - x_i) | N\,m | positive when the lower fibres are stretched
M_{\max} | maximum bending moment | | N\,m
M_{\mathrm{allow}} | permissible bending moment | | N\,m
q | distributed load | | N/m
q_{\max} | greatest permissible distributed load | q_{\max} = \frac{8 M_{\mathrm{allow}}}{L^2} | N/m
x | position of the cross-section | | m | measured from the left or free end
x_i | point of application of the force $F_i$ | | m
F, F_i | external force | | N
F_{\uparrow}, F_{\downarrow} | upward and downward forces to the left of the cut | | N
F_x | horizontal component of the force | F_x = F\cos\alpha | N
F_y | vertical component of the force | F_y = F\sin\alpha | N
A_y, B_y | vertical reactions at the supports | | N
L | length of the beam | | m
\alpha | angle of the force to the horizontal | | °
:::
