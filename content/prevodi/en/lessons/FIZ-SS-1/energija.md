---
izvirnik: 59493ef0eb63
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On a trip to the Vrata valley in the Slovenian Alps you are standing under the Peričnik waterfall. The lower fall drops about $49\,\mathrm{m}$, the upper one only about $15\,\mathrm{m}$ (geodetic survey 2018–19; older guidebooks give $52\,\mathrm{m}$ and $16\,\mathrm{m}$). Your classmate Nika looks at both falls and is convinced: “The lower one is more than three times as high, so the water at its bottom rushes three times as fast.” It sounds logical. But is it true? By the end of the lesson you will have checked it with a pencil, without measuring.

A force acting on a body during a displacement does work $A = F s \cos\alpha$ ($\alpha$ is the angle between the force and the displacement). Bodies near the Earth are acted on by their weight $F_g = mg$.

With energy you can solve many problems **without following the motion in detail**. If you know the height from which a sledge starts, you can calculate its velocity at the bottom without knowing the shape of the slope.

## Razlaga

**1. What energy is.** Energy is a measure of how much work a body can do, or how much work has been done on it. We denote it by $W$; the unit is the **joule**:

$$1\,\mathrm{J} = 1\,\mathrm{N\,m} = 1\,\mathrm{kg\,m^2/s^2}$$

Work and energy are connected: **when a force does work, the energy of a body changes**. Exactly how is shown in points 6 and 7.

**2. Kinetic energy** is the energy of motion. A body with mass $m$ and velocity $v$ has:

$$W_k = \frac{mv^2}{2}$$

Where does this expression come from? We accelerate a body at rest with a constant force $F = ma$ over a distance $s$. From uniformly accelerated motion you know $v^2 = 2as$, so $s = \dfrac{v^2}{2a}$. The force does work $A = Fs = ma \cdot \dfrac{v^2}{2a} = \dfrac{mv^2}{2}$, and the body carries this work with it as kinetic energy. If the body is already moving with velocity $v_1$, the same calculation with $v_2^2 - v_1^2 = 2as$ gives $A = W_{k2} - W_{k1}$: the work of the resultant equals the change in kinetic energy.

The velocity appears *squared*. At twice the velocity the kinetic energy is four times as large.

**3. (Gravitational) potential energy** is the energy due to the position of a body in a gravitational field. A body with mass $m$ at a height $h$ above the chosen zero level has:

$$W_p = mgh$$

Here $g = 9.8\,\mathrm{m/s^2}$. The expression is again work: when we lift a body steadily by $h$, we pull it with a force equal to its weight $mg$ and do work $mgh$. This work is stored in the position. You choose the zero level yourself (the ground, a table, the valley floor). Because only **changes** in potential energy matter, it does not matter where the zero is; but do not change it within one problem.

:::premisli
A stone falls from a cliff to the ground. Would you get a different velocity at the ground if you placed the zero level at the top of the cliff instead of on the ground? Why?
---
No. With the zero at the top, the stone has $W_p = 0$ at the start and a negative $W_p = -mgh$ at the ground. In both cases the potential energy decreases by $mgh$, and it is exactly this that is converted into kinetic energy.
:::

**4. Elastic potential energy** is the energy of a stretched or compressed spring. If a spring has a spring constant $k$ and is stretched or compressed by $x$ from its equilibrium position, then:

$$W_{el} = \frac{kx^2}{2}$$

The unit of $k$ is $\mathrm{N/m}$, and of $x$ it is $\mathrm{m}$. Where does the half come from? The force of a spring is not constant: from the lesson on elasticity you know that it grows with the extension, $F = kx$. The work is therefore the area under the graph of the force, which is a triangle with base $x$ and height $kx$.

:::risba graf
opis: A graph of the spring force F in newtons against the extension x in metres for a spring with k = 200 N/m. The line passes through the origin and reaches 20 N at 0.10 m. The shaded triangle under the line between 0 and 0.10 m has an area of ½ · 0.10 m · 20 N = 1.0 J; this is the elastic potential energy of the spring.
x: 0 .. 0,12 | 0,02 | x (m)
y: 0 .. 25 | 5 | F (N)
lik: 0; 0 -> 0,1; 0 -> 0,1; 20 | oranžna
f: 200*x | modra | 0 .. 0,12
točka: 0,1; 20 | (0,10 m; 20 N) | nad levo
napis: 0,075; 5 | W_{el} = 1,0 J | sredina
podnapis: The area of the triangle under the graph F = kx is the work done in stretching or compressing.
:::

For a spring with $k = 200\,\mathrm{N/m}$, stretched (or compressed) by $0.10\,\mathrm{m}$, the force at the end is $20\,\mathrm{N}$ and the area is $\dfrac{0.10 \cdot 20}{2} = 1.0\,\mathrm{J}$. Again there is a square: at twice the extension the base is twice as long and the height twice as large, so the energy is four times as large.

**5. What happens during a fall?** The wind breaks a dry branch with a mass of $0.10\,\mathrm{kg}$ off the top of a spruce $20\,\mathrm{m}$ high. We neglect air resistance. The table shows the velocity of the branch at four heights. For each height we calculate $W_p = mgh$ and $W_k = \dfrac{mv^2}{2}$:

| $h$ | $v$ | $W_p$ | $W_k$ |
|---|---|---|---|
| $20\,\mathrm{m}$ | $0$ | $19.6\,\mathrm{J}$ | $0$ |
| $15\,\mathrm{m}$ | $9.9\,\mathrm{m/s}$ | $14.7\,\mathrm{J}$ | $4.9\,\mathrm{J}$ |
| $5\,\mathrm{m}$ | $17.1\,\mathrm{m/s}$ | $4.9\,\mathrm{J}$ | $14.7\,\mathrm{J}$ |
| $0$ | $19.8\,\mathrm{m/s}$ | $0$ | $19.6\,\mathrm{J}$ |

Add $W_p$ and $W_k$ in each row. The sum is always $19.6\,\mathrm{J}$. The branch gains exactly as much kinetic energy as it loses potential energy.

:::premisli
At what height does the branch have equal kinetic and potential energy? Predict without calculating.
---
At $10\,\mathrm{m}$, half the height. There each must have half of the sum, $9.8\,\mathrm{J}$. Because $W_p = mgh$ is proportional to the height, it has half its initial value at half the initial height. Check on the graph below: the lines cross at $h = 10\,\mathrm{m}$.
:::

The graph shows the same for all heights at once. The picture shows the branch at $15\,\mathrm{m}$: $14.7\,\mathrm{J}$ of potential and $4.9\,\mathrm{J}$ of kinetic energy. In the app, move the height slider from $20\,\mathrm{m}$ towards the ground. Notice that the point $W_k$ rises by exactly as much as the point $W_p$ drops, while the sum stays on the dashed line at $19.6\,\mathrm{J}$.

:::risba graf
opis: A graph of the energy in joules of a branch with a mass of 0.10 kg against the height h in metres. The line Wₚ = 0.98 · h rises from 0 at the ground to 19.6 J at 20 m. The line Wₖ falls from 19.6 J at the ground to 0 at 20 m. The horizontal dashed line at 19.6 J is their sum. In the app a slider moves the branch; the points on the lines are labelled Wₚ and Wₖ; the value chosen is h = {h} m: Wₚ = {0,98*h:.1} J, Wₖ = {19,6-0,98*h:.1} J, in total 19.6 J.
x: 0 .. 27 | 5 | h (m)
y: 0 .. 24 | 4 | W (J)
drsnik: h | 0 .. 20 | 1 | 15 | height of the branch h in metres
f: 19,6 | siva črtkano | 0 .. 20
f: 0,98*x | modra | 0 .. 20
f: 19,6 - 0,98*x | oranžna | 0 .. 20
napis: 10; 19,6 | sum 19.6 J | nad
črta: h; 0 -> h; 19,6 | siva črtkano
točka: h; 0,98*h | W_p | pod desno
točka: h; 19,6 - 0,98*h | W_k | nad desno
podnapis: h = {h} m: Wₚ = {0,98*h:.1} J, Wₖ = {19,6-0,98*h:.1} J
:::

**6. Conservation of energy.** Why is the sum constant? When a body falls from height $h_1$ to $h_2$, its weight does work $mg(h_1 - h_2)$, since it points in the direction of the displacement. By point 2 the kinetic energy increases by the same amount: $W_{k2} - W_{k1} = mgh_1 - mgh_2 = W_{p1} - W_{p2}$. As much as $W_k$ gains, $W_p$ loses; we rearrange and get $W_{k1} + W_{p1} = W_{k2} + W_{p2}$.

So the pattern from the table holds in general. Energy cannot be created or destroyed, it can only be converted from one form into another or transferred between bodies. In a system without friction or air resistance, **mechanical energy** is conserved:

$$W_k + W_p + W_{el} = \text{const.}$$

For the initial state (1) and the final state (2):

$$W_{k1} + W_{p1} + W_{el1} = W_{k2} + W_{p2} + W_{el2}$$

**7. What about friction?** If friction or air resistance acts, the mechanical energy decreases. The work of the weight and of the spring force is already included in $W_p$ and $W_{el}$. The work of all other forces, for example friction, equals the change in mechanical energy $W = W_k + W_p + W_{el}$:

$$A_{fr} = W_2 - W_1$$

A sledge with a child ($40\,\mathrm{kg}$ in total) sets off from a hill, $10\,\mathrm{m}$ above the bottom, and has $8.0\,\mathrm{m/s}$ at the bottom. At the top it is at rest, $W_1 = 40 \cdot 9.8 \cdot 10 = 3920\,\mathrm{J}$, at the bottom $W_2 = \dfrac{40 \cdot 8.0^2}{2} = 1280\,\mathrm{J}$. Friction did work $A_{fr} = 1280\,\mathrm{J} - 3920\,\mathrm{J} = -2640\,\mathrm{J}$; it is negative because the friction force opposes the motion. Without friction the sledge would have $14\,\mathrm{m/s}$.

These $2640\,\mathrm{J}$ **have not disappeared**: they were converted into internal energy (the snow and the runners warm up slightly). The total energy is still conserved.

**8. How to solve problems with energy.**

1. Identify the initial and the final state.
2. Choose the zero level for potential energy.
3. For each state, write down which forms of energy are present.
4. Set the total energies equal and make the unknown the subject.

In the simulation below (“Conservation of mechanical energy”), release the skater from the edge of the ramp without friction and watch the bars (the simulation labels energy $E$: $E_p$ is our $W_p$, $E_k$ our $W_k$). The kinetic bar grows by as much as the potential one drops. Then increase the friction: the skater no longer returns to the initial height, but the “total” bar stays the same, because the internal energy grows (the bar $Q$).

## Rešeni primeri

### Example 1: the kinetic energy of a car

A car with a mass of $1000\,\mathrm{kg}$ travels at a velocity of $72\,\mathrm{km/h}$. What is its kinetic energy? What would it be at twice the velocity?

**Podatki:** $m = 1000\,\mathrm{kg}$, $v = 72\,\mathrm{km/h}$; in the second part twice the velocity $2v$
**Iščemo:** the kinetic energy $W_k$ at velocity $v$ and at velocity $2v$

:::formula
$W_k = \dfrac{mv^2}{2}$ (the velocity must be in $\mathrm{m/s}$: we divide $\mathrm{km/h}$ by $3.6$)
:::

**Rešitev:**

1. **Unit conversion.** The formula requires $\mathrm{m/s}$: $72\,\mathrm{km/h} = 72 : 3.6 = 20\,\mathrm{m/s}$.
2. **Substitute:** $W_k = \dfrac{mv^2}{2} = \dfrac{1000 \cdot 20^2}{2} = \dfrac{1000 \cdot 400}{2} = 200\,000\,\mathrm{J} = 200\,\mathrm{kJ}$.
3. **Twice the velocity:** $v = 40\,\mathrm{m/s}$, $W_k = \dfrac{1000 \cdot 1600}{2} = 800\,000\,\mathrm{J} = 800\,\mathrm{kJ}$.
4. **Check:** $800 : 200 = 4$, so the energy is indeed four times as large. That is why braking at high velocity takes so long: the brakes have to remove four times as much energy.

### Example 2: a falling stone

After a night frost a stone breaks off a rock face and falls from a height of $5.0\,\mathrm{m}$ (the initial velocity is $0$). At what velocity does it hit the ground? Neglect air resistance.

**Podatki:** $h = 5.0\,\mathrm{m}$, $v_0 = 0$, $g = 9.8\,\mathrm{m/s^2}$, air resistance neglected
**Iščemo:** the velocity $v$ just above the ground

:::formula
Conservation of mechanical energy: $W_{p1} = W_{k2}$, so $mgh = \dfrac{mv^2}{2}$
:::

**Rešitev:**

1. **The states.** (1) The stone is at rest at height $h$. (2) The stone is just above the ground. We choose the zero level at the ground.
2. **Energy in state 1:** $W_{k1} = 0$ (at rest), $W_{p1} = mgh$.
3. **Energy in state 2:** $W_{p2} = 0$ (the height is $0$), $W_{k2} = \dfrac{mv^2}{2}$.
4. **Conservation:** $mgh = \dfrac{mv^2}{2}$. We can cancel the mass, so the velocity does not depend on the mass of the stone.
5. **Make the velocity the subject:** $v^2 = 2gh = 2 \cdot 9.8 \cdot 5.0 = 98\,\mathrm{m^2/s^2}$, so $v = \sqrt{98} \approx 9.9\,\mathrm{m/s}$.
6. **Check with the table for the branch:** the branch also fell $5\,\mathrm{m}$ from $20$ to $15\,\mathrm{m}$ and had $9.9\,\mathrm{m/s}$. We do not know the mass of the stone and do not need it; the velocity is the same as for the branch with a mass of $0.10\,\mathrm{kg}$: the mass really has no effect.

### Example 3: a spring launches a body

We compress a spring with a spring constant of $k = 200\,\mathrm{N/m}$ by $x = 0.10\,\mathrm{m}$. In front of it lies a body with a mass of $m = 0.050\,\mathrm{kg}$ on a smooth horizontal surface (no friction). When we release the spring, it launches the body.
a) At what velocity does the body leave the spring?
b) The body then slides up a smooth slope. To what height does it rise?

:::risba skica
opis: A sketch of the problem. On the left is a wall with a compressed spring attached to it, k = 200 N/m. The compression x = 0.10 m is marked below the surface: from the compressed end of the spring to the position where the end of the uncompressed spring would be. Next to the spring is a body with a mass of 0.050 kg on a smooth horizontal surface. The arrow v shows that after the launch the body slides to the right. The surface passes into a smooth slope; on the slope a point is marked where the body stops, at height h above the surface.
območje: 0; -1 .. 13; 5
pravokotnik: 0; 0,5 .. 0,4; 2,4 | siva
črta: 0,4; 0,5 -> 6; 0,5 -> 11; 4,5 | debelo
črta: 0,4; 1 -> 0,6; 1,3 -> 0,8; 0,7 -> 1; 1,3 -> 1,2; 0,7 -> 1,4; 1,3 -> 1,6; 0,7 -> 1,8; 1 | modra
pravokotnik: 1,8; 0,5 .. 2,8; 1,5 | oranžna
napis: 1,1; 1,6 | k | nad
napis: 2,3; 1,5 | m | nad
puščica: 3,2; 1 -> 4,8; 1 | v | nad
črta: 1,8; 0,5 -> 1,8; -0,5 | siva črtkano
črta: 2,8; 0,5 -> 2,8; -0,5 | siva črtkano
puščica: 1,8; -0,3 -> 2,8; -0,3 | x | pod
točka: 9,125; 3 | stops | nad levo
črta: 9,125; 3 -> 12; 3 | siva črtkano
črta: 11; 0,5 -> 12; 0,5 | siva črtkano
puščica: 12; 0,5 -> 12; 3 | h | desno
:::

**Podatki:** $k = 200\,\mathrm{N/m}$, $x = 0.10\,\mathrm{m}$, $m = 0.050\,\mathrm{kg}$, $g = 9.8\,\mathrm{m/s^2}$, the surface and the slope are frictionless
**Iščemo:** a) the velocity $v$ at which the body leaves the spring; b) the height $h$ to which it rises

:::formula
Conservation of mechanical energy: $W_{el} = \dfrac{kx^2}{2}$, $\dfrac{kx^2}{2} = \dfrac{mv^2}{2}$ (a) and $\dfrac{mv^2}{2} = mgh$ (b)
:::

**Rešitev:**

1. **Initial energy (compressed spring):** $W_{el} = \dfrac{kx^2}{2} = \dfrac{200 \cdot 0.10^2}{2} = \dfrac{200 \cdot 0.01}{2} = 1.0\,\mathrm{J}$.
2. **a) All the elastic potential energy is converted into kinetic energy:** $\dfrac{mv^2}{2} = 1.0\,\mathrm{J}$.
3. $v^2 = \dfrac{2 \cdot 1.0}{0.050} = 40\,\mathrm{m^2/s^2}$, so $v = \sqrt{40} \approx 6.3\,\mathrm{m/s}$.
4. **b) At the top the body stops for a moment;** all the kinetic energy has become potential energy: $mgh = 1.0\,\mathrm{J}$.
5. $h = \dfrac{1.0}{0.050 \cdot 9.8} = \dfrac{1.0}{0.49} \approx 2.0\,\mathrm{m}$.
6. **Check:** in both parts the total energy is $1.0\,\mathrm{J}$ all the time; only its form has changed: elastic, kinetic, potential.

### Example 4: your turn – Nika's claim

Now you can judge what Nika claimed under Peričnik. Take the newer measurements. At the edge the water is almost at rest. What is the velocity of the water at the bottom of the lower fall ($49\,\mathrm{m}$), and what at the bottom of the upper one ($15\,\mathrm{m}$)? Is the first really three times as large? Neglect air resistance.

**Podatki:** $h_1 = 49\,\mathrm{m}$ (lower fall), $h_2 = 15\,\mathrm{m}$ (upper fall), initial velocity $0$, $g = 9.8\,\mathrm{m/s^2}$, air resistance neglected
**Iščemo:** the velocities $v_1$ and $v_2$ at the bottom of the falls and their ratio

:::formula
$mgh = \dfrac{mv^2}{2}$, so $v = \sqrt{2gh}$
:::

**Rešitev:**

1. **Conservation:** the potential energy of the water at the top is converted into kinetic energy by the bottom; the mass cancels, so the same holds for every drop.
2. **Upper fall:** $v_2^2 = 2gh_2 = 2 \cdot 9.8 \cdot 15 = 294\,\mathrm{m^2/s^2}$, so $v_2 = \sqrt{294} \approx 17.1\,\mathrm{m/s}$.
3. **Lower fall:** $v_1^2 = 2gh_1 = 2 \cdot 9.8 \cdot 49 = 960.4\,\mathrm{m^2/s^2}$.
4. Calculate $v_1$ and compare the two velocities.

:::premisli
What is $v_1$ and what does it mean for Nika's claim?
---
$v_1 = \sqrt{960.4} \approx 31.0\,\mathrm{m/s}$. The ratio $31.0 : 17.1 \approx 1.8$: the water is not three times faster, but only about $1.8$ times. What is about $3.3$ times larger is the height and the **energy** of every kilogram of water, whereas the velocity grows with the square root of the height ($\sqrt{3.3} \approx 1.8$). Nika is wrong. As it falls, the water breaks up into drops, so the air slows it down noticeably; the actual velocity is smaller, but the ratio stays below $3$.
:::

## Pogoste napake

- **“Three times higher, three times faster.”** This is how Nika reasoned. What grows in proportion to the height is the energy, while the velocity grows only with the square root of the height: $v = \sqrt{2gh}$. At twice the height the velocity is only $\sqrt{2} \approx 1.41$ times larger. On the graph below, point A is at a height of $15\,\mathrm{m}$ ($17.1\,\mathrm{m/s}$), point B at twice the height $30\,\mathrm{m}$ ($24.2\,\mathrm{m/s}$). In the app, move the height slider: B is always twice as high as A, but the ratio of the velocities stays $1.41$. Correction: first compare the energies, and only then calculate the velocities from them.
- **Forgotten square or factor $\tfrac12$.** For $m = 2\,\mathrm{kg}$ and $v = 3\,\mathrm{m/s}$ we have $W_k = 9\,\mathrm{J}$. Anyone who calculates $mv$ gets $6\,\mathrm{kg\,m/s}$: that is momentum, not energy. Anyone who forgets the $2$ and calculates $mv^2$ gets $18\,\mathrm{J}$. In $W_k$ and $W_{el}$ the square is only on $v$ or $x$ respectively, and we divide the whole expression by $2$. Correction: write down the formula before you substitute numbers. Watch the units too: first divide $\mathrm{km/h}$ by $3.6$.
- **Confusing the extension $x$ with the length of the spring.** A spring is $15\,\mathrm{cm}$ long and you compress it to $10\,\mathrm{cm}$; what belongs in the formula is $x = 0.05\,\mathrm{m}$, not $0.15\,\mathrm{m}$ or $0.10\,\mathrm{m}$. The energy depends on the change in length from the equilibrium position.
- **“Energy gets lost.”** A sledge on soft snow arrives at the bottom more slowly, so it seems that energy has disappeared. In fact part of the mechanical energy was converted into internal energy: the snow and the runners warm up slightly. Correction: say “the mechanical energy decreases”; the total is conserved.
- **“A heavier stone falls faster.”** A heavier stone does have more potential energy, but also more mass that has to be accelerated. In $mgh = \dfrac{mv^2}{2}$ the mass cancels. Without air resistance a heavier and a lighter stone fall with the same velocity.

:::risba graf
opis: A graph of the velocity v in metres per second that a body reaches when falling from a height h in metres without air resistance: the curve v = √(2gh) rises more and more slowly. Point A is at a height of {h} m with a velocity of {sqrt(196*h/10):.1} m/s, point B at twice the height {2*h} m with a velocity of {sqrt(392*h/10):.1} m/s. In the app the height of A is changed with a slider; the ratio of the velocities is always 1.41.
x: 0 .. 120 | 20 | h (m)
y: 0 .. 50 | 10 | v (m/s)
drsnik: h | 10 .. 50 | 5 | 15 | height of point A in metres
f: sqrt(196*x/10) | modra | 0 .. 120
črta: h; 0 -> h; sqrt(196*h/10) | siva črtkano
črta: 2*h; 0 -> 2*h; sqrt(392*h/10) | siva črtkano
točka: h; sqrt(196*h/10) | A | nad levo
točka: 2*h; sqrt(392*h/10) | B | nad levo
podnapis: A: {h} m, {sqrt(196*h/10):.1} m/s; B: {2*h} m, {sqrt(392*h/10):.1} m/s; ratio {sqrt(392*h/10)/sqrt(196*h/10):.2}
:::

## Povzetek

- The unit of energy is the joule ($\mathrm{J}$). The work of the resultant equals the change in kinetic energy.
- Kinetic energy: $W_k = \dfrac{mv^2}{2}$.
- (Gravitational) potential energy: $W_p = mgh$; we measure the height from the chosen zero level.
- Elastic potential energy: $W_{el} = \dfrac{kx^2}{2}$.
- Without friction and air resistance, mechanical energy is conserved: $W_k + W_p + W_{el} = \text{const.}$ The work of friction equals the change in mechanical energy, $A_{fr} = W_2 - W_1 < 0$; this part becomes internal energy, and the total is conserved.
- In problems: identify the states, choose the zero level, write down the energies and set them equal.

## Drugače: Korak za korakom s številkami

Let us follow the body from Example 3 ($m = 0.050\,\mathrm{kg}$, $k = 200\,\mathrm{N/m}$) from the compressed spring to the top of the slope. In every row the sum of all three energies is $1.0\,\mathrm{J}$.

| State | $W_{el}$ | $W_k$ | $W_p$ |
|---|---|---|---|
| compression $0.10\,\mathrm{m}$, at rest | $1.0\,\mathrm{J}$ | $0$ | $0$ |
| compression still $0.05\,\mathrm{m}$ | $0.25\,\mathrm{J}$ | $0.75\,\mathrm{J}$ | $0$ |
| leaves the spring | $0$ | $1.0\,\mathrm{J}$ | $0$ |
| on the slope, $h = 1.0\,\mathrm{m}$ | $0$ | $0.51\,\mathrm{J}$ | $0.49\,\mathrm{J}$ |
| top, $h = 2.0\,\mathrm{m}$ | $0$ | $0$ | $1.0\,\mathrm{J}$ |

What the numbers say:

- When the spring has relaxed halfway, it has only a quarter of its energy left, $\dfrac{200 \cdot 0.05^2}{2} = 0.25\,\mathrm{J}$. The square works on the way down too.
- So at that moment the body already has $0.75\,\mathrm{J}$ of kinetic energy and a velocity of $v = \sqrt{\dfrac{2 \cdot 0.75}{0.050}} \approx 5.5\,\mathrm{m/s}$, almost as much as the final $6.3\,\mathrm{m/s}$.
- Halfway up the slope the velocity is $v = \sqrt{\dfrac{2 \cdot 0.51}{0.050}} \approx 4.5\,\mathrm{m/s}$, not half of $6.3\,\mathrm{m/s}$.

## Drugače: Kot zgodba

A droplet of water lies in a puddle by the sea. The Sun warms it, it evaporates and rises with the moist air into a cloud. The energy for the rise came from the Sun; in the cloud it now has a lot of potential energy.

Over the mountains it falls as rain. The air slows it down strongly: part of its energy becomes the internal energy of the air, so it falls relatively slowly.

It flows down a stream to a waterfall. At the edge it still has $W_p$ relative to the pool below, and in the fall this turns into $W_k$. Without air resistance it would have almost $20\,\mathrm{m/s}$ at the bottom of a $20$-metre waterfall, but the jet breaks up into spray and again the air slows it down.

In the pool the splashing calms down. The kinetic energy has not disappeared: the water and the rocks are very slightly warmer. The energy did not come from nothing and did not disappear, it only changed form.

## Preveri se

? After a winter storm an icicle breaks off a roof. Without air resistance it would have a velocity of $36\,\mathrm{km/h}$ at the ground. From what height did it fall?
= 5.1 m | 0.1
~ 66 | You did not convert the velocity to $\mathrm{m/s}$: $36\,\mathrm{km/h} = 10\,\mathrm{m/s}$.
~ 10.2 | You forgot the $2$: from $mgh = \dfrac{mv^2}{2}$ it follows that $h = \dfrac{v^2}{2g}$, not $\dfrac{v^2}{g}$.
~ 0.51 | You did not square the velocity: $h = \dfrac{v^2}{2g}$.
> $36\,\mathrm{km/h} = 36 : 3.6 = 10\,\mathrm{m/s}$. From $mgh = \dfrac{mv^2}{2}$ we get $h = \dfrac{v^2}{2g} = \dfrac{100}{19.6} \approx 5.1\,\mathrm{m}$. The mass cancels, so we do not need it.

? Maja calculated the elastic potential energy of a spring with $k = 100\,\mathrm{N/m}$ compressed by $0.20\,\mathrm{m}$: “$W_{el} = k x^2 = 100 \cdot 0.04 = 4\,\mathrm{J}$.” Where is the mistake?
- There is no mistake, the result is correct.
~ The calculation $100 \cdot 0.04$ does give $4$, but the formula is wrong: the division by $2$ is missing.
+ She forgot to divide by $2$; the correct value is $2\,\mathrm{J}$.
- She should have substituted the extension in centimetres, so $x = 20$.
~ The formula uses base units: $k$ in $\mathrm{N/m}$, so $x$ in metres. With centimetres her formula would give $100 \cdot 20^2 = 40\,000\,\mathrm{J}$.
- She should have squared $k$, not $x$.
~ The square is on the extension: the energy grows with the square of the compression, but in proportion to $k$.
> $W_{el} = \dfrac{kx^2}{2} = \dfrac{100 \cdot 0.04}{2} = 2\,\mathrm{J}$. The half comes from the fact that the spring force grows from $0$ to $kx$ during compression: the work is the area of a triangle.

? You throw a stone obliquely upwards along a slope. The bars show its potential and kinetic energy at point A and its potential energy at the higher point B. Neglect air resistance. How much kinetic energy does the stone have at point B?
:::risba stolpci
opis: A bar chart with values in joules. The potential energy at point A is 30 J, the kinetic energy at point A is 50 J, the potential energy at point B is 60 J.
stolpec: W_p (A) | 30
stolpec: W_k (A) | 50
stolpec: W_p (B) | 60
os: W (J)
korak: 10
:::
= 20 J | 0.5
~ 50 | Kinetic energy is not conserved on its own: the stone has risen, so part of the kinetic energy has become potential energy.
~ 30 | This is only the change in potential energy, $60 - 30$. The kinetic energy at B is the sum at A minus the potential energy at B.
~ 140 | You do not add up energies from both points. The total energy is the same at every point, $80\,\mathrm{J}$.
> The total energy at A is $30\,\mathrm{J} + 50\,\mathrm{J} = 80\,\mathrm{J}$ and it is conserved. At B we have $W_k = 80\,\mathrm{J} - 60\,\mathrm{J} = 20\,\mathrm{J}$.

? Order the bodies from the smallest to the largest kinetic energy.
1. rock: $4\,\mathrm{kg}$; $1\,\mathrm{m/s}$
2. snowball: $1\,\mathrm{kg}$; $3\,\mathrm{m/s}$
3. stone: $2\,\mathrm{kg}$; $3\,\mathrm{m/s}$
4. pebble: $0.5\,\mathrm{kg}$; $8\,\mathrm{m/s}$
> The energies are $2\,\mathrm{J}$; $4.5\,\mathrm{J}$; $9\,\mathrm{J}$ and $16\,\mathrm{J}$. The pebble, which is the lightest, has the most energy, because velocity appears squared, but mass only linearly.

? A sledge goes down a snowy slope and at the bottom is slower than it would be without friction. Which statement is true?
+ The mechanical energy decreased, but the total energy was conserved.
- Part of the energy disappeared during the ride.
~ Energy does not disappear. Only mechanical energy is missing; it was converted into internal energy.
- The mechanical energy was conserved, the sledge is just heavier.
~ The mass of the sledge has not changed. With friction the mechanical energy decreases.
- Without friction a heavier sledge would be faster at the bottom than a lighter one.
~ Without friction the mass in $mgh = \dfrac{mv^2}{2}$ cancels: all sledges would have the same velocity.
> Friction converts part of the mechanical energy into the internal energy of the snow and the runners, so at the bottom the sledge does not have all of its initial potential energy in the form of kinetic energy. The total energy is conserved.

? A hailstone with a diameter of $1\,\mathrm{cm}$ falls from a cloud $1\,\mathrm{km}$ above the ground. Without air resistance it would arrive at a velocity of $v = \sqrt{2gh} = 140\,\mathrm{m/s}$. According to one meteorological estimate, such a hailstone actually falls at about $9\,\mathrm{m/s}$. Why?
- Because the energy of the hailstone disappears during the fall.
~ Energy does not disappear; it is converted into another form.
- Because the potential energy at the start was less than $mgh$.
~ At a height of $1\,\mathrm{km}$ we have $W_p = mgh$, and that does not change. The difference arises during the fall.
- Because velocity grows in proportion to the height, not with the square root of the height.
~ It is the energy that grows in proportion to the height; without air resistance the velocity would grow with the square root of the height. This relationship does not explain the difference.
+ Because air resistance converts almost all the potential energy into the internal energy of the air and the hailstone.
> In a long fall air resistance is not negligible. At $9\,\mathrm{m/s}$ the hailstone has only $(9/140)^2 \approx 0.004$, that is, about $0.4\,\%$ of the kinetic energy it would have without air resistance. The rest has become internal energy; the total energy stays the same, because the air and the hailstone warm up slightly.

<<RACUN
vrednost: 72/3.6 | 20
vrednost: 1000*20^2/2 | 200000
vrednost: 1000*40^2/2 | 800000
vrednost: sqrt(2*9.8*5.0) | 9.9
vrednost: 200*0.10^2/2 | 1.0
vrednost: sqrt(2*1.0/0.050) | 6.3
vrednost: 1.0/(0.050*9.8) | 2.0
vrednost: sqrt(2*9.8*15) | 17.1
vrednost: sqrt(2*9.8*49) | 31.0
vrednost: 0.10*9.8*20 | 19.6
vrednost: 0.10*9.8*10 | 9.8
vrednost: 0.10*9.8*5 | 4.9
vrednost: 0.10*9.8*15 | 14.7
vrednost: (9/140)^2 | 0.004
vrednost: 36/3.6 | 10
vrednost: 10^2/(2*9.8) | 5.1
vrednost: 40*9.8*10 | 3920
vrednost: 40*8.0^2/2 | 1280
vrednost: 1280-3920 | -2640
vrednost: sqrt(2*9.8*10) | 14
vrednost: 200*0.05^2/2 | 0.25
vrednost: sqrt(2*0.75/0.050) | 5.5
vrednost: 0.050*9.8*1.0 | 0.49
vrednost: sqrt(2*0.51/0.050) | 4.5
vrednost: 30+50-60 | 20
vrednost: 0.5*8^2/2 | 16
vrednost: sqrt(2*9.8*1000) | 140
vrednost: 100*0.20^2/2 | 2
>>

:::simboli
W_k | kinetic energy | W_k = \dfrac{mv^2}{2} | J | substitute the velocity in m/s
W_p | potential energy | W_p = mgh | J | we measure the height from the chosen zero level
W_{el} | elastic potential energy | W_{el} = \dfrac{kx^2}{2} | J
W_{k1}, W_{p1}, W_{el1} | kinetic, potential and elastic potential energy in state 1 | | J
W_{k2}, W_{p2}, W_{el2} | kinetic, potential and elastic potential energy in state 2 | | J
m | mass | | kg
v | velocity | | m/s
g | gravitational acceleration | | m/s^2 | 9{,}8 m/s²
h | height above the zero level | | m
h_1, h_2 | height in state 1 and 2; for the waterfalls $49\,\mathrm{m}$ and $15\,\mathrm{m}$ | | m
v_1, v_2 | velocity in state 1 and 2; for the waterfalls the velocity of the water at the bottom | | m/s
v_0 | initial velocity | | m/s
W | mechanical energy | W = W_k + W_p + W_{el} | J
W_1, W_2 | mechanical energy in state 1 and 2 | | J
A_{fr} | work of friction | A_{fr} = W_2 - W_1 | J | negative, because friction opposes the sliding
F_g | weight | F_g = mg | N
k | spring constant of the spring | | N/m
x | extension or compression of the spring | | m | from the equilibrium position
E_p, E_k | potential and kinetic energy in the simulation (here W_p, W_k) | | J
Q | internal energy (heat) produced by friction | | J
\alpha | angle between the force and the displacement | | °
A | work | A = F s \cos\alpha | J | the work of the resultant equals the change in $W_k$
F | force | | N
s | distance | | m
a | acceleration | a = F/m | m/s^2
:::
