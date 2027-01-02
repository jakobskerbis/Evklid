---
izvirnik: 90978f43c169
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In the middle of the 19th century, Europe was criss-crossed by a network of telegraph lines. The map of this network was also an electric circuit: the towns were nodes, the wires between them were branches, and the stations housed batteries and receivers. Engineers had to know how much current would reach the receiver in a distant town, whether the battery was strong enough and what would happen when a new station was connected.

Gustav Kirchhoff wrote down the rules for currents at nodes and voltages around loops as early as 1845, while still a student. The two rules hold for every circuit, but for a large network they give a great many equations. In 1883 the French telegraph engineer Léon Charles Thévenin published a theorem that lets you replace the whole network “behind” a chosen receiver with one source and one resistor. Hermann von Helmholtz had written down a similar finding earlier. In 1899 Arthur Kennelly published how to replace a delta of resistors with a star.

These three ideas are still basic tools of electrical engineering today: with them you can calculate any DC circuit, not only one that breaks down into series and parallel parts.

## Razlaga

First, the circuit we will use throughout. Draw it like a small map:

:::risba skica
opis: A circuit with two sources. At the top in the middle is node A, at the bottom in the middle is node D. The left branch from D to A contains the source U 1 and the resistor R 1, the right branch from D to A contains the source U 2 and the resistor R 2, and the middle branch from A to D contains the resistor R 3. The positive terminal of both sources is at the top.
območje: 0; 0 .. 10; 6
črta: 1; 3,6 -> 1; 5 -> 2; 5
črta: 4; 5 -> 6; 5
črta: 8; 5 -> 9; 5 -> 9; 3,6
črta: 9; 2,4 -> 9; 1 -> 1; 1 -> 1; 2,4
črta: 5; 5 -> 5; 3,8
črta: 5; 2,2 -> 5; 1
krog: 1; 3 | 0,6 | modra
krog: 9; 3 | 0,6 | modra
pravokotnik: 2; 4,7 .. 4; 5,3 | oranžna
pravokotnik: 6; 4,7 .. 8; 5,3 | oranžna
pravokotnik: 4,7; 2,2 .. 5,3; 3,8 | oranžna
napis: 1; 3 | U_1 | sredina | modra
napis: 9; 3 | U_2 | sredina | modra
napis: 1,2; 4 | + | desno
napis: 8,8; 4 | + | levo
napis: 3; 5,4 | R_1 | nad
napis: 7; 5,4 | R_2 | nad
napis: 5,4; 3 | R_3 | desno
točka: 5; 5 | A | nad
točka: 5; 1 | D | pod
podnapis: A circuit with two sources and nodes A and D.
:::

On the left is the source $U_1 = 12\,\mathrm{V}$ with the resistor $R_1 = 2\,\Omega$, on the right the source $U_2 = 3\,\mathrm{V}$ with the resistor $R_2 = 2\,\Omega$, in the middle the resistor $R_3 = 4\,\Omega$. The positive terminal of both sources is at the top. You will not find any series or parallel combinations here, because the sources are in different branches.

On the map we first look for the **nodes**: points where at least three wires meet. Here there are two, $A$ and $D$. A part of the circuit between two nodes that carries the same current throughout is a **branch**. A **loop** is any closed path along the branches, like a round trip that ends where it began.

| Branch | Elements | Path | Current |
|---|---|---|---|
| 1 | $U_1$, $R_1$ | $D \to A$ | $I_1$ |
| 2 | $U_2$, $R_2$ | $D \to A$ | $I_2$ |
| 3 | $R_3$ | $A \to D$ | $I_3$ |

We chose the directions of the currents in the table ourselves. If a current comes out negative, it flows in the opposite direction, and that is not a mistake.

**Kirchhoff's laws in the picture.** Charge does not build up at a node: as much current flows out as flows in (Kirchhoff's current law, KCL). So at node $A$ we have $I_1 + I_2 = I_3$. Around every loop the sum of the voltages is zero (Kirchhoff's voltage law, KVL), just as the sum of the climbs and descents on a round trip is zero. A circuit with $n$ nodes and $b$ branches gives $n - 1$ independent node equations and $b - n + 1$ independent loop equations. In our case these are $1$ and $2$.

**The node-potential method.** We choose one node as the **reference** and assign it the potential $0$, like sea level on a map. Let this be $D$. The only unknown is then the potential $V_A$. We express the current in each branch with it and Ohm's law, e.g. $I_3 = \frac{V_A}{R_3}$. When we substitute these expressions into KCL, we get a single equation.

:::premisli
How many unknowns would the node-potential method have for a circuit with five nodes? And how many for a circuit in which two nodes are connected by ten parallel branches?
---
With five nodes, four (all except the reference node). With two nodes only one, no matter how many parallel branches connect them; the number of loop equations there would be $10 - 2 + 1 = 9$.
:::

**The mesh-current method.** Now imagine that a separate current circulates around each “window” (mesh) of the circuit: $I_a$ around the left one, $I_b$ around the right one, both clockwise. The outer branches carry only one mesh current. The shared branch with $R_3$ carries both, in opposite directions, so the current there is $I_a - I_b$. For each mesh we write KVL and get two equations with two unknowns. The method pays off when there are fewer meshes than nodes without the reference node.

**The Thevenin equivalent source.** Often we are interested in the current in just one branch, e.g. in a receiver. Imagine the rest of the circuit as a closed box with two terminals. Thévenin showed that, seen from outside, every such box of linear resistors and sources behaves like one source $U_\mathrm{Th}$ with a series resistor $R_\mathrm{Th}$:

- $U_\mathrm{Th}$ is the **open-circuit** voltage at the terminals (load disconnected);
- $R_\mathrm{Th}$ is the resistance between the terminals when we “switch off” the sources: we replace a voltage source with a short circuit and a current source with an open circuit.

The current in the load $R_\mathrm{p}$ is then

$$I_\mathrm{p} = \frac{U_\mathrm{Th}}{R_\mathrm{Th} + R_\mathrm{p}}$$

:::premisli
You short-circuit the terminals of the box. What current flows, and what can you conclude from this about $R_\mathrm{Th}$ if you can measure only the open-circuit voltage and the short-circuit current?
---
The current is $I_k = \frac{U_\mathrm{Th}}{R_\mathrm{Th}}$, because $R_\mathrm{p} = 0$. Hence $R_\mathrm{Th} = \frac{U_\mathrm{Th}}{I_k}$: two measurements at the terminals are enough, and you do not need to know what is inside the box.
:::

**Star and delta.** Three resistors between three points $A$, $B$, $C$ can be connected in **delta** (each between two of the points) or in **star** (each from one point to a common centre). On a map, this is the difference between three towns connected by three roads and three towns with roads to one common crossroads. The two circuits are equivalent if the resistance between every two points is the same. From delta to star:

$$R_A = \frac{R_{AB} R_{CA}}{R_{AB} + R_{BC} + R_{CA}}$$

In the numerator are the two delta resistors that meet at $A$; you get $R_B$ and $R_C$ in the same way. Conversely, from star to delta:

$$R_{AB} = R_A + R_B + \frac{R_A R_B}{R_C}$$

For three equal resistors, $R_Y = \frac{R_\Delta}{3}$ holds. The replacement breaks up a **bridge circuit** (a circuit in which no pair of resistors is in series or in parallel), and the circuit falls apart into series and parallel parts.

## Rešeni primeri

### Example 1: node potential

For the circuit on the map above, calculate the potential of node $A$ and the currents in all the branches.

**Podatki:** $U_1 = 12\,\mathrm{V}$, $U_2 = 3\,\mathrm{V}$, $R_1 = 2\,\Omega$, $R_2 = 2\,\Omega$, $R_3 = 4\,\Omega$, reference node $D$
**Iščemo:** $V_A$, $I_1$, $I_2$, $I_3$

:::formula
KCL at $A$: $\dfrac{U_1 - V_A}{R_1} + \dfrac{U_2 - V_A}{R_2} = \dfrac{V_A}{R_3}$
:::

**Rešitev:**

1. Branch 1: the potential at the top of the source is $U_1$, and on the other side of $R_1$ it is $V_A$, so $I_1 = \frac{U_1 - V_A}{R_1}$. The same goes for branch 2.
2. We substitute: $\frac{12 - V_A}{2} + \frac{3 - V_A}{2} = \frac{V_A}{4}$.
3. We multiply by $4$ to get rid of the fractions: $24 - 2V_A + 6 - 2V_A = V_A$, so $30 = 5V_A$ and $V_A = 6\,\mathrm{V}$.
4. Currents: $I_1 = (12 - 6)/2 = 3\,\mathrm{A}$, $I_2 = (3 - 6)/2 = -1.5\,\mathrm{A}$, $I_3 = 6/4 = 1.5\,\mathrm{A}$.
5. We check KCL: $3 + (-1.5) = 1.5$. It holds.
6. Answer: $V_A = 6\,\mathrm{V}$. The current through $R_3$ is $1.5\,\mathrm{A}$. The current $I_2$ is negative: $1.5\,\mathrm{A}$ flows from $A$ into the right-hand source, which is therefore being charged.

### Example 2: the same circuit with mesh currents

Solve the same circuit with the mesh-current method and check the result from Example 1.

**Podatki:** $U_1 = 12\,\mathrm{V}$, $U_2 = 3\,\mathrm{V}$, $R_1 = 2\,\Omega$, $R_2 = 2\,\Omega$, $R_3 = 4\,\Omega$; mesh currents $I_a$ (left) and $I_b$ (right), both clockwise
**Iščemo:** $I_a$, $I_b$ and the current through $R_3$

:::formula
Left mesh: $U_1 = R_1 I_a + R_3 (I_a - I_b)$

Right mesh: $-U_2 = R_3 (I_b - I_a) + R_2 I_b$
:::

**Rešitev:**

1. Left mesh: we cross the source $U_1$ from minus to plus (we gain voltage) and lose voltage across the resistors. We substitute: $12 = 6 I_a - 4 I_b$.
2. Right mesh: we cross the source $U_2$ from plus to minus, so there is $-U_2$ on the left-hand side. We substitute: $-3 = -4 I_a + 6 I_b$.
3. We multiply the first equation by $3$ and the second by $2$ and add them so that $I_b$ drops out: $36 - 6 = 10 I_a$, so $I_a = 30/10 = 3\,\mathrm{A}$.
4. From the second equation: $6 I_b = -3 + 12 = 9$, so $I_b = 9/6 = 1.5\,\mathrm{A}$.
5. Current through $R_3$: $I_a - I_b = 3 - 1.5 = 1.5\,\mathrm{A}$, downwards.
6. Answer: $I_a = 3\,\mathrm{A}$, $I_b = 1.5\,\mathrm{A}$, and the current through $R_3$ is $1.5\,\mathrm{A}$, the same as in Example 1. The right mesh current flows clockwise through $U_2$ from plus to minus, so it charges the source.

### Example 3: a telegraph line

A battery in Ljubljana has a voltage of $60\,\mathrm{V}$ (we neglect its internal resistance). The line to Celje has a resistance of $400\,\Omega$. In Celje, a device with a resistance of $600\,\Omega$ is connected between the line and earth. From Celje to Maribor runs a line with a resistance of $260\,\Omega$, and in Maribor there is a receiver between the line and earth. What current flows through a receiver of $100\,\Omega$ and what current through a receiver of $400\,\Omega$?

**Podatki:** $U = 60\,\mathrm{V}$, $R_1 = 400\,\Omega$, $R_2 = 600\,\Omega$, $R_3 = 260\,\Omega$, $R_\mathrm{p} = 100\,\Omega$ or $400\,\Omega$
**Iščemo:** the current through the receiver $I_\mathrm{p}$ for both loads

:::formula
$U_\mathrm{Th} = U \dfrac{R_2}{R_1 + R_2}$, $R_\mathrm{Th} = \dfrac{R_1 R_2}{R_1 + R_2} + R_3$, $I_\mathrm{p} = \dfrac{U_\mathrm{Th}}{R_\mathrm{Th} + R_\mathrm{p}}$
:::

**Rešitev:**

1. We disconnect the receiver. No current then flows through $R_3$, so the voltage in Maribor equals the voltage across the device in Celje (a voltage divider): $U_\mathrm{Th} = 60 \cdot 600/1000 = 36\,\mathrm{V}$.
2. We replace the battery with a short circuit. Looking from Maribor, we see $R_3$ in series with the parallel combination of $R_1$ and $R_2$: $R_\mathrm{Th} = 240 + 260 = 500\,\Omega$, because $400 \cdot 600/1000 = 240$.
3. Receiver of $100\,\Omega$: $I_\mathrm{p} = 36/600 = 0.06\,\mathrm{A}$.
4. Receiver of $400\,\Omega$: $I_\mathrm{p} = 36/900 = 0.04\,\mathrm{A}$.
5. Answer: the current through the receiver is $60\,\mathrm{mA}$ and $40\,\mathrm{mA}$ respectively. For the second load we did not have to solve the whole circuit again, only the last step.

### Example 4: your turn – a bridge circuit

Between the terminals $A$ and $D$ there is a bridge circuit: $R_{AB} = 20\,\Omega$, $R_{BC} = 30\,\Omega$, $R_{CA} = 50\,\Omega$ form a delta, from $B$ to $D$ there is $14\,\Omega$, and from $C$ to $D$ there is $5\,\Omega$. What is the resistance between $A$ and $D$?

**Podatki:** $R_{AB} = 20\,\Omega$, $R_{BC} = 30\,\Omega$, $R_{CA} = 50\,\Omega$, $R_{BD} = 14\,\Omega$, $R_{CD} = 5\,\Omega$
**Iščemo:** equivalent resistance $R_{AD}$

:::formula
$R_A = \dfrac{R_{AB} R_{CA}}{\Sigma}$, $R_B = \dfrac{R_{AB} R_{BC}}{\Sigma}$, $R_C = \dfrac{R_{BC} R_{CA}}{\Sigma}$, $\Sigma = R_{AB} + R_{BC} + R_{CA}$
:::

**Rešitev:**

1. No pair is in series or in parallel, so we replace the delta $ABC$ with a star. Sum: $20 + 30 + 50 = 100$.
2. $R_A = 20 \cdot 50/100 = 10\,\Omega$, $R_B = 20 \cdot 30/100 = 6\,\Omega$, $R_C = 30 \cdot 50/100 = 15\,\Omega$.
3. From $A$, $R_A$ leads to the centre $S$. From $S$ to $D$ there are two paths: through $R_B$ and $14\,\Omega$, and through $R_C$ and $5\,\Omega$. Finish it yourself, then check:

:::premisli
What is $R_{AD}$?
---
Paths from $S$ to $D$: $6 + 14 = 20\,\Omega$ and $15 + 5 = 20\,\Omega$. In parallel: $10\,\Omega$. In series with $R_A$: $R_{AD} = 10 + 10 = 20\,\Omega$.
:::

## Pogoste napake

Most mistakes with these methods come not from the algebra but from the picture of the circuit.

- **A negative current is “a mistake”.** On seeing $I_2 = -1.5\,\mathrm{A}$, the student starts looking for an error or changes the sign. We chose the direction ourselves. The minus only tells us that the current flows in the direction opposite to the arrow.
- **A shared branch with one current.** In KVL for the left mesh the student writes $R_3 I_a$ instead of $R_3 (I_a - I_b)$. The shared branch carries both mesh currents. Correction: for every resistor, ask yourself which meshes share it.
- **Too many node equations.** The student writes KCL for all the nodes, including the reference node, and gets a dependent system. Only $n - 1$ are independent.
- **$R_\mathrm{Th}$ with the source working.** The student calculates the resistance between the terminals by leaving the source in the circuit, or by replacing it with an open circuit instead of a short circuit. A voltage source ideally has zero internal resistance, so it is replaced by a short circuit.
- **The wrong pair in the star formula.** For $R_A$ the student takes two resistors that do not meet at $A$ (e.g. $R_{BC} R_{CA}$). Correction: in the numerator are the two that “embrace” the vertex $A$.

## Povzetek

- Node: a junction of at least three wires; branch: a path between two nodes with the same current; loop: a closed path.
- KCL: the sum of the currents at a node is zero; KVL: the sum of the voltages around a loop is zero. Independent equations: $n - 1$ for nodes, $b - n + 1$ for loops.
- Node method: reference potential $0$, the unknowns are the potentials of the other nodes, and we express the branch currents with Ohm's law.
- Mesh method: each mesh has its own current; in a shared branch the current is the difference of the mesh currents.
- Thevenin: a part of a circuit with two terminals $\to$ $U_\mathrm{Th}$ (open terminals) and $R_\mathrm{Th}$ (voltage sources short-circuited); $I_\mathrm{p} = \frac{U_\mathrm{Th}}{R_\mathrm{Th} + R_\mathrm{p}}$.
- Delta $\to$ star: $R_A = \frac{R_{AB} R_{CA}}{\Sigma}$; for equal resistors $R_Y = R_\Delta / 3$.
- A negative result only means that the current flows in the opposite direction.

## Za izpit

You need to be able to state:
- the definitions of node, branch and loop and both of Kirchhoff's laws (KCL, KVL);
- the number of independent equations: $n - 1$ for nodes and $b - n + 1$ for loops, and when each method is shorter;
- the procedure for the node-potential method (reference node, branch currents with Ohm's law, KCL) and for the mesh-current method (the current in a shared branch is the difference of the mesh currents, KVL);
- Thevenin's theorem with its condition (linear resistors and sources), how to determine $U_\mathrm{Th}$ and $R_\mathrm{Th}$, and the relationship $R_\mathrm{Th} = \frac{U_\mathrm{Th}}{I_k}$;
- the formulas for the delta $\to$ star and star $\to$ delta conversions with the condition for equivalence, and the special case $R_Y = \frac{R_\Delta}{3}$.

### Task 1

A bridge circuit is supplied by a source $U = 10\,\mathrm{V}$ between the upper node $P$ and the lower node $Q$ (the positive terminal is at $P$). From $P$ to $B$ there is a resistor $R_1 = 100\,\Omega$, from $B$ to $Q$ a resistor $R_2 = 150\,\Omega$, from $P$ to $C$ a resistor $R_3 = 200\,\Omega$, and from $C$ to $Q$ a resistor $R_4 = 50\,\Omega$. A meter with a resistance $R_5 = 100\,\Omega$ is connected between $B$ and $C$. (a) Using the Thevenin equivalent source with respect to the terminals $B$ and $C$, calculate the current through the meter. (b) Check the result with the node-potential method. (c) What current does the source supply?

**Rešitev:**

1. We disconnect the meter. Two independent voltage dividers remain. With the reference node $Q$: $V_B = 10 \cdot \frac{150}{100 + 150} = 6\,\mathrm{V}$, $V_C = 10 \cdot \frac{50}{200 + 50} = 2\,\mathrm{V}$.
2. Open-circuit voltage: $U_\mathrm{Th} = V_B - V_C = 6 - 2 = 4\,\mathrm{V}$ (terminal $B$ is at the higher potential).
3. We short-circuit the source; $P$ and $Q$ become the same point. Between $B$ and this point, $R_1$ and $R_2$ are in parallel: $\frac{100 \cdot 150}{250} = 60\,\Omega$. Between $C$ and this point, $R_3$ and $R_4$ are in parallel: $\frac{200 \cdot 50}{250} = 40\,\Omega$.
4. The two pairs are in series between $B$ and $C$: $R_\mathrm{Th} = 60 + 40 = 100\,\Omega$.
5. Current through the meter: $I_5 = \frac{U_\mathrm{Th}}{R_\mathrm{Th} + R_5} = \frac{4}{100 + 100} = 0.02\,\mathrm{A}$, from $B$ towards $C$.
6. Check with node potentials (unknowns $V_B$, $V_C$). KCL at $B$: $\frac{10 - V_B}{100} = \frac{V_B}{150} + \frac{V_B - V_C}{100}$. We multiply by $300$: $8 V_B - 3 V_C = 30$.
7. KCL at $C$: $\frac{10 - V_C}{200} + \frac{V_B - V_C}{100} = \frac{V_C}{50}$. We multiply by $200$: $-2 V_B + 7 V_C = 10$.
8. We multiply the second equation by $4$ and add the first: $25 V_C = 70$, so $V_C = 2.8\,\mathrm{V}$. From the first: $V_B = \frac{30 + 3 \cdot 2.8}{8} = 4.8\,\mathrm{V}$.
9. $I_5 = \frac{4.8 - 2.8}{100} = 0.02\,\mathrm{A}$. This agrees with point 5.
10. The source current is the sum of the currents through $R_1$ and $R_3$: $\frac{10 - 4.8}{100} + \frac{10 - 2.8}{200} = 0.052 + 0.036 = 0.088\,\mathrm{A}$.
11. Answer: the current through the meter is $20\,\mathrm{mA}$ from $B$ towards $C$, and the source supplies $88\,\mathrm{mA}$. Thevenin gave the meter current in five steps without a system of equations; the node method also gave all the potentials.

### Task 2

Derive the formulas for converting a delta of resistors $R_{AB}$, $R_{BC}$, $R_{CA}$ into an equivalent star $R_A$, $R_B$, $R_C$. State precisely the condition for equivalence that you start from.

**Rešitev:**

1. Condition: the two circuits are equivalent if the resistance between each pair of points is the same in both circuits when the third point is open.
2. Between $A$ and $B$ ($C$ open), in the delta $R_{AB}$ is in parallel with the series combination $R_{BC} + R_{CA}$, while in the star $R_A$ and $R_B$ are in series. With the notation $\Sigma = R_{AB} + R_{BC} + R_{CA}$: $R_A + R_B = \frac{R_{AB}(R_{BC} + R_{CA})}{\Sigma}$.
3. Similarly for the other two pairs: $R_B + R_C = \frac{R_{BC}(R_{CA} + R_{AB})}{\Sigma}$ and $R_C + R_A = \frac{R_{CA}(R_{AB} + R_{BC})}{\Sigma}$.
4. We add the first and third equations and subtract the second. On the left, $2 R_A$ remains.
5. On the right, the numerator is $R_{AB} R_{BC} + R_{AB} R_{CA} + R_{CA} R_{AB} + R_{CA} R_{BC} - R_{BC} R_{CA} - R_{BC} R_{AB} = 2 R_{AB} R_{CA}$.
6. So $R_A = \frac{R_{AB} R_{CA}}{\Sigma}$. By cyclically permuting the labels we get $R_B = \frac{R_{AB} R_{BC}}{\Sigma}$ and $R_C = \frac{R_{BC} R_{CA}}{\Sigma}$.
7. Check with a special case: for three equal resistors $R_\Delta$ we have $R_Y = \frac{R_\Delta^2}{3 R_\Delta} = \frac{R_\Delta}{3}$.
8. Conclusion: the star resistor at a vertex is the product of the delta resistors that meet at that vertex, divided by the sum of all three. The equivalence holds only for the terminals $A$, $B$, $C$; the currents in the individual delta and star resistors are different.

### Task 3

A circuit of linear resistors and sources is enclosed in a box with two terminals. When we connect a $10\,\Omega$ resistor to them, we measure a voltage of $4\,\mathrm{V}$ across it; with a $40\,\Omega$ resistor we measure $8\,\mathrm{V}$. (a) Determine $U_\mathrm{Th}$, $R_\mathrm{Th}$ and the short-circuit current. (b) State Thevenin's theorem precisely and explain why two measurements are enough.

**Rešitev:**

1. Load currents: $\frac{4}{10} = 0.4\,\mathrm{A}$ and $\frac{8}{40} = 0.2\,\mathrm{A}$.
2. For the equivalent source, $U_\mathrm{Th} = U_\mathrm{p} + R_\mathrm{Th} I_\mathrm{p}$ holds, where $U_\mathrm{p}$ is the voltage across the load. Two measurements: $U_\mathrm{Th} = 4 + 0.4 R_\mathrm{Th}$ and $U_\mathrm{Th} = 8 + 0.2 R_\mathrm{Th}$.
3. We equate the two equations: $0.2 R_\mathrm{Th} = 4$, so $R_\mathrm{Th} = 20\,\Omega$.
4. $U_\mathrm{Th} = 4 + 0.4 \cdot 20 = 12\,\mathrm{V}$.
5. Short-circuit current: $I_k = \frac{U_\mathrm{Th}}{R_\mathrm{Th}} = \frac{12}{20} = 0.6\,\mathrm{A}$.
6. Check: at $40\,\Omega$ we have $I_\mathrm{p} = \frac{12}{20 + 40} = 0.2\,\mathrm{A}$ and a voltage of $40 \cdot 0.2 = 8\,\mathrm{V}$. It holds.
7. Theorem: with respect to two terminals, every circuit of linear resistors and sources behaves like an ideal voltage source $U_\mathrm{Th}$ (the open-circuit voltage) with a series resistor $R_\mathrm{Th}$ (the resistance between the terminals when the voltage sources are short-circuited and the current sources are open-circuited).
8. Explanation: the equivalent source has only two parameters, and the relationship between the voltage and the current at the terminals is a line $U_\mathrm{p} = U_\mathrm{Th} - R_\mathrm{Th} I_\mathrm{p}$. A line is determined by two points, so two different loads are enough; open terminals and a short circuit are just a special choice of these two points. For a nonlinear circuit the relationship is not a line and the conclusion does not hold.
9. Answer: $U_\mathrm{Th} = 12\,\mathrm{V}$, $R_\mathrm{Th} = 20\,\Omega$, $I_k = 0.6\,\mathrm{A}$.

## Drugače: Z analogijo

Think of electric potential as height above sea level on a hiking map. The reference node is sea level. The voltage between two points is the height difference.

- A source is a cable car: it lifts people by a constant height $U$.
- A resistor is a footpath downhill: the height falls, and the more the path “resists”, the greater the drop needed for the same stream of people.
- KVL: if you go on a round trip and return to your starting point, you have descended exactly as much in total as you have climbed.
- KCL: at a fork in the path the hikers split up, and nobody disappears.

The node method asks how high each fork is. The mesh method follows groups of hikers who walk around the individual circular trails. Thevenin says that, for a visitor at one viewpoint, the whole landscape behind it is equivalent to one cable car and one path. Star and delta are two networks of paths that give the same “effort” between three mountain huts.

## Drugače: Uporaba v stroki

**Testing a car battery.** A mechanic does not take a battery apart but measures its two Thevenin parameters. Without a load, the reading is $12.6\,\mathrm{V}$. The mechanic then loads it with $200\,\mathrm{A}$ using a load tester and reads $10.6\,\mathrm{V}$ at the terminals. So $2\,\mathrm{V}$ is lost across the internal resistance, and therefore $R_\mathrm{Th} = \frac{2}{200} = 0.01\,\Omega$. As a battery ages, $R_\mathrm{Th}$ grows; the mechanic uses it to judge whether the battery will still start the engine in winter.

**Measuring bridge.** Scales and force sensors have four strain gauges of $350\,\Omega$ each in a bridge circuit supplied with $5\,\mathrm{V}$. The designer replaces the bridge with a Thevenin source with $R_\mathrm{Th} = 350\,\Omega$. If one strain gauge changes by $0.1\,\%$, then $U_\mathrm{Th} \approx 1.25\,\mathrm{mV}$. The amplifier must have an input resistance much greater than $R_\mathrm{Th}$: at $1\,\mathrm{M\Omega}$ the error is only $0.035\,\%$.

**Circuit simulators.** Programs from the SPICE family solve circuits with an extended node-potential method: for every node except the reference node they automatically write KCL and solve a system of linear equations, even for circuits with several thousand nodes.

## Preveri se

? Which statement is **not** one of the rules for calculating the Thevenin resistance $R_\mathrm{Th}$?
- We disconnect the load between the terminals.
~ This is one of the rules: $R_\mathrm{Th}$ is the resistance of the circuit “behind” the terminals, without the load.
- We replace an ideal voltage source with a short circuit.
~ This is one of the rules: an ideal voltage source has no internal resistance.
+ We leave the voltage source working and measure the voltage at the terminals.
- We replace an ideal current source with an open circuit.
~ This is one of the rules: an ideal current source has infinite internal resistance.
> With the source working we measure the open-circuit voltage, that is $U_\mathrm{Th}$, not $R_\mathrm{Th}$. For $R_\mathrm{Th}$ we switch the sources off.

? A delta has $R_{AB} = 10\,\Omega$, $R_{BC} = 20\,\Omega$, $R_{CA} = 30\,\Omega$. What is the resistor $R_A$ of the equivalent star?
- $3.3\,\Omega$
~ This is $\frac{R_{AB} R_{BC}}{60}$, which is $R_B$. For $R_A$ you take the resistors that meet at $A$.
+ $5\,\Omega$
- $10\,\Omega$
~ This is $\frac{R_{BC} R_{CA}}{60} = R_C$: the numerator contains the resistor opposite $A$.
- $40\,\Omega$
~ This is the sum $R_{AB} + R_{CA}$. We multiply the two resistors and divide by the sum of all three.
> $R_A = \frac{R_{AB} R_{CA}}{R_{AB} + R_{BC} + R_{CA}} = \frac{10 \cdot 30}{60} = 5\,\Omega$.

? We connect loads with ever greater resistance $R_\mathrm{p}$ to the terminals of a Thevenin source. What happens to the voltage across the load?
- It falls towards zero, because a greater resistance reduces the current.
~ The current does fall, but the voltage across the load is $R_\mathrm{p} I_\mathrm{p}$. It falls towards zero when $R_\mathrm{p}$ tends to zero.
- It stays equal to $U_\mathrm{Th}$ for every load.
~ No, because current flows through $R_\mathrm{Th}$ and part of the voltage is lost across it.
+ It increases and approaches $U_\mathrm{Th}$.
> A greater $R_\mathrm{p}$ means a smaller current and therefore a smaller drop across $R_\mathrm{Th}$. With a very large load resistance the circuit is almost open and the voltage is almost $U_\mathrm{Th}$.

? A student is solving the circuit on the map with mesh currents. (1) Chooses $I_a$ and $I_b$ clockwise. (2) Left mesh: $U_1 = R_1 I_a + R_3 I_a$. (3) Right mesh: $-U_2 = R_3 (I_b - I_a) + R_2 I_b$. (4) Solves the system of two equations. Which step is wrong?
- Step 1
~ The direction of the mesh currents can be chosen freely; clockwise is the usual choice.
+ Step 2
- Step 3
~ This equation is correct: the shared branch carries $I_b - I_a$, and we cross the source $U_2$ from plus to minus.
- Step 4
~ Two meshes give two independent equations, which is the right number.
> The shared branch with $R_3$ carries both mesh currents in opposite directions. Correct: $U_1 = R_1 I_a + R_3 (I_a - I_b)$.

? A power bank shows $5.0\,\mathrm{V}$ without a load. When it charges a phone with a current of $1.0\,\mathrm{A}$, it shows $4.8\,\mathrm{V}$. What is its internal (Thevenin) resistance?
- $4.8\,\Omega$
~ This is $\frac{4.8\,\mathrm{V}}{1\,\mathrm{A}}$, the resistance of the phone, not of the power bank.
- $5.0\,\Omega$
~ The open-circuit voltage divided by the load current is not $R_\mathrm{Th}$; that would give you $R_\mathrm{Th} + R_\mathrm{p}$.
+ $0.2\,\Omega$
- $0.02\,\Omega$
~ A decimal point error: $\frac{0.2\,\mathrm{V}}{1.0\,\mathrm{A}}$ is $0.2\,\Omega$.
> $5.0 - 4.8 = 0.2\,\mathrm{V}$ is lost across the internal resistance, so $R_\mathrm{Th} = \frac{0.2\,\mathrm{V}}{1.0\,\mathrm{A}} = 0.2\,\Omega$.

:::simboli
U_1, U_2 | source voltages | | V
R_1, R_2, R_3 | branch resistances | | Ω
V_A | potential of node $A$ | | V | relative to the reference node $D$
I_1, I_2, I_3 | branch currents | | A | we choose the direction ourselves
I_a, I_b | mesh currents | | A | clockwise
U | battery voltage | | V
U_\mathrm{Th} | Thevenin voltage | | V | open-circuit voltage
R_\mathrm{Th} | Thevenin resistance | R_\mathrm{Th} = \frac{U_\mathrm{Th}}{I_k} | Ω | sources switched off
A | node or point $A$ | | | a vertex in star and delta
I_k | short-circuit current | I_k = \frac{U_\mathrm{Th}}{R_\mathrm{Th}} | A
R_\mathrm{p} | load resistance | | Ω
I_\mathrm{p} | current through the load | I_\mathrm{p} = \frac{U_\mathrm{Th}}{R_\mathrm{Th} + R_\mathrm{p}} | A
R_{AB}, R_{BC}, R_{CA} | delta resistors | | Ω
R_A, R_B, R_C | star resistors | R_A = \frac{R_{AB} R_{CA}}{\Sigma} | Ω
\Sigma | sum of the delta resistors | \Sigma = R_{AB} + R_{BC} + R_{CA} | Ω
R_Y | star resistor (equal resistors) | R_Y = \frac{R_\Delta}{3} | Ω
R_\Delta | delta resistor (equal resistors) | | Ω
:::
