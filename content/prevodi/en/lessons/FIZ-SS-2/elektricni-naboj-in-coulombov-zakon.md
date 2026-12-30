---
izvirnik: 2551db6d4068
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Before painting a window frame, a decorator sticks on masking tape. Try something similar yourself, preferably with clear sticky tape, because paper masking tape does not charge up well. Stick two pieces of tape to a table, pull them off quickly and hold them by their ends next to each other. The pieces move apart. Now stick one piece to the table and the other onto its back, peel both off the table together and separate them quickly. These two attract each other.

**Puzzle:** why does the same tape sometimes repel and sometimes attract? Before you read on, write down your explanation. Hint: think about what happens at the contact when you tear the tape off the surface.

Researchers in the 18th century knew of similar experiments. They knew that some bodies attract each other and others repel. Some already suspected that the force weakens with the square of the distance, and may even have tested this, but they did not publish their measurements. In 1785 the French engineer Charles-Augustin de Coulomb was the first to publish precise measurements, made with a **torsion balance**: a charged ball on a small rod hanging from a thin wire turned when he brought another charged ball close to it, and from the angle of rotation he calculated the force. His law is the basis for the electric field, which comes next.

## Razlaga

**1. Two kinds of charge.** Rub a balloon against your hair. The balloon then attracts hair, while two balloons rubbed in this way repel each other. A body that attracts or repels other bodies in this way is **electrically charged**: it has an **electric charge**. There are two kinds of charge, **positive** and **negative**:

- like charges (both $+$ or both $-$) **repel** each other,
- unlike charges ($+$ and $-$) **attract** each other.

*Hitro preverjanje:* a balloon rubbed against hair is negative. A piece of tape moves away from it. What is the charge of the tape? (Negative.)

**2. Where charge comes from.** Every atom has positive protons in its nucleus and negative electrons around the nucleus. Usually there is an equal amount of both charges, so the body is **neutral**. During rubbing some electrons pass from the hair to the balloon. The balloon then has too many electrons and is negative, while the hair has too few and is positive. The charge was not created, it was only transferred. This is the **law of conservation of charge**: the total charge stays the same.

Now you can solve the puzzle. The pieces of tape torn off the table get a charge of the same kind, so they repel each other. When you separate the pieces stuck together, electrons pass from one to the other: one becomes positive, the other negative, so they attract each other.

We denote charge by $e$; its unit is the **ampere second** ($\mathrm{As}$), also called the coulomb ($1\,\mathrm{C} = 1\,\mathrm{As}$). The smallest charge that a free particle has is the **elementary charge** $e_0 = 1.6 \cdot 10^{-19}\,\mathrm{As}$: a proton has charge $+e_0$, an electron $-e_0$. Every charge is a whole number of elementary charges, $e = N e_0$.

*Hitro preverjanje:* a piece of tape has a charge of $-3.2 \cdot 10^{-18}\,\mathrm{As}$. How many excess electrons does it have? ($20$.)

**3. Measuring the force.** Instead of Coulomb's balls let's take two table tennis balls coated with graphite paint, which conducts electricity. We charge both with the same charge $5.0 \cdot 10^{-8}\,\mathrm{As}$ and measure the force at different distances between their centres. We would measure roughly this:

| $r$ [cm] | measured $F$ [mN] | $F$ compared with $10\,\mathrm{cm}$ |
|---|---|---|
| $10$ | $2.24$ | $1$ |
| $20$ | $0.57$ | $\approx \frac{1}{4}$ |
| $30$ | $0.24$ | $\approx \frac{1}{9}$ |

The measurements have a small scatter, but the pattern is clear. At twice the distance the force is four times smaller, at three times the distance nine times smaller. The force is **inversely proportional to the square of the distance**, just as in the law of gravitation. But how do we change the charge if we cannot measure it? Coulomb's trick: touch the charged ball with an identical, uncharged ball. The charge is shared equally between the two, because they are identical, so each has half of the original. When at $10\,\mathrm{cm}$ we halve the charge on one ball in this way, we measure approximately half the force, $1.1\,\mathrm{mN}$; twice the charge would give twice the force, $4.5\,\mathrm{mN}$. The force is **proportional to each of the charges**. This is how Coulomb reasoned too: from measurements with scatter he recognised a simple rule.

The curve on the graph shows this rule, and the three measurements from the table (orange points, the first labelled “measurement”) lie almost on it. The point labelled F on the curve is at $10\,\mathrm{cm}$ and $2.25\,\mathrm{mN}$. In the app, move the distance slider to $20\,\mathrm{cm}$: the point drops to $0.56\,\mathrm{mN}$, a quarter. At $30\,\mathrm{cm}$ it drops to $0.25\,\mathrm{mN}$, a ninth. Notice that the curve falls steeply at small $r$, while far away it approaches the axis only slowly. Then use the other slider to double the charge: at $10\,\mathrm{cm}$ you get $4.50\,\mathrm{mN}$.

:::risba graf
opis: Graph of the force F in millinewtons against the distance r in centimetres between the balls. The curve falls with distance, steeply close up, slowly far away. The three orange points are the measurements from the table at 10, 20 and 30 cm. In the app the distance and the charge of the second ball are changed with sliders. The chosen values are r = {r} cm and a charge of the second ball {n} times the original: the force is {225*n/(r*r):.2} mN.
x: 0 .. 45 | 5 | r (cm)
y: 0 .. 7 | 1 | F (mN)
drsnik: r | 10 .. 40 | 5 | 10 | distance r in centimetres
drsnik: n | 1 .. 3 | 1 | 1 | how many times larger the charge of the second ball is
f: 225*n/x^2 | modra | 10 .. 40
točka: 10; 2,24 | measurement | levo | oranžna
točka: 20; 0,57 | | | oranžna
točka: 30; 0,24 | | | oranžna
točka: r; 225*n/r^2 | F | nad
podnapis: r = {r} cm, charge {n} times: F = {225*n/(r*r):.2} mN
:::

:::premisli
What force would we measure at a distance of $40\,\mathrm{cm}$? Predict it from the table, not from the formula.
---
The distance is four times larger than at $10\,\mathrm{cm}$, so the force is $4^2 = 16$ times smaller: $\dfrac{2.24}{16} = 0.14\,\mathrm{mN}$. In the app, check this with the slider.
:::

**4. Coulomb's law.** We combine both findings into one formula. We call charges **point charges** when the bodies are small compared with the distance between them. Balls with a diameter of $4\,\mathrm{cm}$ are still small enough at $10\,\mathrm{cm}$ and more. With balls that are almost touching, the charge redistributes itself, so the formula holds only approximately.

The force between point charges $e_1$ and $e_2$ at distance $r$ is

$$F = \frac{e_1 e_2}{4\pi\varepsilon_0 r^2}$$

The constant $\varepsilon_0 = 8.85 \cdot 10^{-12}\,\mathrm{(As)^2/(N\,m^2)}$ is the **permittivity of free space** (electric constant). For calculations it is handy that $\dfrac{1}{4\pi\varepsilon_0} \approx 9.0 \cdot 10^9\,\mathrm{N\,m^2/(As)^2}$. Let's check the first row of the table:

$$F = 9.0 \cdot 10^9 \cdot \frac{5.0 \cdot 10^{-8} \cdot 5.0 \cdot 10^{-8}}{0.10^2}$$

$$F \approx 2.3 \cdot 10^{-3}\,\mathrm{N}$$

From the table: $2.24\,\mathrm{mN}$, which agrees with the formula.

*Hitro preverjanje:* charges in a conductor can move freely. Would conducting balls with unlike charges at $5\,\mathrm{cm}$ attract each other more strongly or more weakly than predicted by the formula with the distance between the centres? (More strongly: the charges are pulled to the near sides of the balls, so they are closer together than the centres.)

What you need to know about this force:

- It acts along the line joining the two charges. For like charges it is repulsive, for unlike charges attractive (picture below).
- An **equally large** force acts on both charges in opposite directions (Newton's third law), even if one charge is much larger.
- We put the magnitudes of the charges into the formula and determine the direction of the force separately from the signs.
- For uniformly charged spheres, $r$ is the distance between the centres.

:::risba skica
opis: At the top two small balls, both marked with a plus; the arrows of the force F point outwards from the balls, and the balls repel each other. At the bottom a ball with a plus and a ball with a minus; the arrows of the force F point towards each other, and the balls attract. The distance r is marked between the centres of the bottom pair. All four arrows are equally long.
območje: 0; 0 .. 8; 6
enota: 38
krog: 2; 4,5 | 0,6 | oranžna
napis: 2; 4,5 | + | sredina | debelo
krog: 6; 4,5 | 0,6 | oranžna
napis: 6; 4,5 | + | sredina | debelo
puščica: 1,4; 4,5 -> 0,2; 4,5 | F | nad
puščica: 6,6; 4,5 -> 7,8; 4,5 | F | nad
krog: 2; 1,8 | 0,6 | oranžna
napis: 2; 1,8 | + | sredina | debelo
krog: 6; 1,8 | 0,6 | modra
napis: 6; 1,8 | − | sredina | debelo
puščica: 2,6; 1,8 -> 3,8; 1,8 | F | nad
puščica: 5,4; 1,8 -> 4,2; 1,8 | F | nad
črta: 2; 0,6 -> 6; 0,6 | siva
napis: 4; 0,6 | r | pod
podnapis: Like charges repel, unlike charges attract. The two forces are always equal in size.
:::

*Hitro preverjanje:* you double both charges, the distance stays the same. By what factor does the force change? (It increases fourfold.)

In the app there is a simulation “Coulomb's law” next to the lesson. In it, place two charges at some distance and write down the force. Then double the distance. Watch whether the force halves or drops to a quarter, and what happens when you change the sign of one charge.

**5. Comparison with gravitation.** Coulomb's law and the law of gravitation both fall off with the square of the distance, but the differences are large. Gravitation always attracts, while the electric force can also repel. And the electric force is incomparably stronger: between an electron and a proton it is approximately $10^{39}$ times larger than the gravitational one (Example 2).

:::premisli
If the electric force is so strong, why do you not feel any electric force between you and the classmate at your desk?
---
Because both bodies are almost exactly neutral. Each has equal amounts of positive and negative charge, so the attractive and repulsive forces between all the particles cancel almost completely. Gravitation cannot cancel out, because it always only attracts, so for large bodies such as the Earth it is the one that prevails.
:::

## Rešeni primeri

### Example 1: table tennis balls

Two table tennis balls with a conducting coating have charges $+4.0 \cdot 10^{-8}\,\mathrm{As}$ and $-4.0 \cdot 10^{-8}\,\mathrm{As}$. Their centres are $12.0\,\mathrm{cm}$ apart. What is the force between them, and is it attractive or repulsive?

**Podatki:** $e_1 = 4.0 \cdot 10^{-8}\,\mathrm{As}$ (positive), $e_2 = 4.0 \cdot 10^{-8}\,\mathrm{As}$ (negative), $r = 12.0\,\mathrm{cm}$, $\dfrac{1}{4\pi\varepsilon_0} = 9.0 \cdot 10^9\,\mathrm{N\,m^2/(As)^2}$
**Iščemo:** the magnitude of the force $F$ and its direction

:::formula
$F = \dfrac{e_1 e_2}{4\pi\varepsilon_0 r^2}$
:::

**Rešitev:**

1. Balls with a diameter of $4\,\mathrm{cm}$ are small compared with $12\,\mathrm{cm}$, so we may treat them as point charges.
2. We convert the distance to metres, because the constant is written with metres: $r = 0.120\,\mathrm{m}$, $r^2 = 0.0144\,\mathrm{m^2}$.
3. We substitute the magnitudes of the charges: $F = 9.0 \cdot 10^9 \cdot \dfrac{4.0 \cdot 10^{-8} \cdot 4.0 \cdot 10^{-8}}{0.0144} = 1.0 \cdot 10^{-3}\,\mathrm{N}$.
4. The charges are unlike, so the force is attractive.
5. Answer: the balls attract each other with a force of $1.0\,\mathrm{mN}$.

### Example 2: electric and gravitational force in an atom

In a hydrogen atom the electron and the proton are approximately $5.3 \cdot 10^{-11}\,\mathrm{m}$ apart (the Bohr radius). What is the electric force between them? How many times larger is it than the gravitational one?

**Podatki:** $e_0 = 1.6 \cdot 10^{-19}\,\mathrm{As}$ (charge of the proton and of the electron), $r = 5.3 \cdot 10^{-11}\,\mathrm{m}$, $m_e = 9.1 \cdot 10^{-31}\,\mathrm{kg}$, $m_p = 1.67 \cdot 10^{-27}\,\mathrm{kg}$, $G = 6.67 \cdot 10^{-11}\,\mathrm{N\,m^2/kg^2}$, $\dfrac{1}{4\pi\varepsilon_0} = 9.0 \cdot 10^9\,\mathrm{N\,m^2/(As)^2}$
**Iščemo:** the electric force $F_e$ and the ratio $\dfrac{F_e}{F_g}$

:::formula
$F_e = \dfrac{e_0^2}{4\pi\varepsilon_0 r^2}$, $F_g = G\,\dfrac{m_e m_p}{r^2}$
:::

**Rešitev:**

1. Square of the distance: $r^2 = (5.3 \cdot 10^{-11})^2 = 2.809 \cdot 10^{-21}\,\mathrm{m^2}$.
2. Electric force: $F_e = 9.0 \cdot 10^9 \cdot \dfrac{(1.6 \cdot 10^{-19})^2}{2.809 \cdot 10^{-21}} \approx 8.2 \cdot 10^{-8}\,\mathrm{N}$.
3. Gravitational force: $F_g = 6.67 \cdot 10^{-11} \cdot \dfrac{9.1 \cdot 10^{-31} \cdot 1.67 \cdot 10^{-27}}{2.809 \cdot 10^{-21}} \approx 3.6 \cdot 10^{-47}\,\mathrm{N}$.
4. Ratio: $\dfrac{F_e}{F_g} \approx \dfrac{8.2 \cdot 10^{-8}}{3.6 \cdot 10^{-47}} \approx 2.3 \cdot 10^{39}$. The distance cancels out in the division, so the ratio holds at any distance.
5. Answer: the electric force is about $8.2 \cdot 10^{-8}\,\mathrm{N}$, approximately $2.3 \cdot 10^{39}$ times larger than the gravitational one. The atom is held together by the electric force.

### Example 3: a hovering polystyrene bead

Anyone who has broken or sanded polystyrene insulation boards knows that the tiny beads stick to hands and tools: they become charged. We drop two identical polystyrene beads into a vertical transparent tube. The tube is needed because otherwise the upper bead would slip off sideways: the hovering is stable only in the vertical direction. The lower one lies on the bottom, and the upper one hovers above it, because the electric force makes them repel. Each has a mass of $0.30\,\mathrm{mg}$ (this is the mass of a polystyrene bead with a diameter of about $3\,\mathrm{mm}$) and a charge of $-2.0 \cdot 10^{-10}\,\mathrm{As}$. How high above the centre of the lower bead is the centre of the upper one?

**Podatki:** $m = 0.30\,\mathrm{mg}$, $e_1 = e_2 = e = 2.0 \cdot 10^{-10}\,\mathrm{As}$ (both negative), $g = 9.8\,\mathrm{m/s^2}$, $\dfrac{1}{4\pi\varepsilon_0} = 9.0 \cdot 10^9\,\mathrm{N\,m^2/(As)^2}$
**Iščemo:** the distance $r$ between the centres

:::formula
Condition for hovering (equation): $\dfrac{e^2}{4\pi\varepsilon_0 r^2} = mg$, hence $r^2 = \dfrac{e^2}{4\pi\varepsilon_0\, mg}$
:::

**Rešitev:**

1. We convert the mass to kilograms: $m = 0.30\,\mathrm{mg} = 3.0 \cdot 10^{-7}\,\mathrm{kg}$.
2. Weight of the upper bead: $F_g = mg = 3.0 \cdot 10^{-7} \cdot 9.8 = 2.94 \cdot 10^{-6}\,\mathrm{N}$.
3. The bead is at rest, so the repulsive electric force upwards is as large as the weight downwards.
4. From the condition we express $r^2$: $r^2 = \dfrac{9.0 \cdot 10^9 \cdot (2.0 \cdot 10^{-10})^2}{2.94 \cdot 10^{-6}} \approx 1.22 \cdot 10^{-4}\,\mathrm{m^2}$.
5. We take the square root: $r \approx 0.011\,\mathrm{m}$.
6. Answer: the centre of the upper bead hovers approximately $1.1\,\mathrm{cm}$ above the centre of the lower one.

The graph shows both forces on the upper bead. The electric force falls with distance, the weight is always $2.94\,\mathrm{\mu N}$. The bead hovers where the lines cross, at $1.11\,\mathrm{cm}$. Closer in, the electric force would push it up; higher up, the weight would pull it back. In the app, use the slider to double the charge to $4.0 \cdot 10^{-10}\,\mathrm{As}$: the intersection moves to $2.21\,\mathrm{cm}$, twice as high. At the smallest charge, $1.5 \cdot 10^{-10}\,\mathrm{As}$, the intersection is at $0.83\,\mathrm{cm}$; beads with a diameter of $0.3\,\mathrm{cm}$ are already quite close together there. Why exactly twice? The force grows with $e^2$ and falls with $r^2$, so they match when $r$ increases by the same factor as $e$.

:::risba graf
opis: Graph of the forces on the upper bead in micronewtons against the distance r in centimetres. The falling curve is the electric force, the horizontal dashed line is the weight 2.94 µN. The bead hovers at the intersection. In the app the charge of each bead is changed with a slider. The chosen value is {q:.1}·10⁻¹⁰ As: the intersection is at r = {sqrt(90*q*q/294):.2} cm.
x: 0 .. 3,5 | 0,5 | r (cm)
y: 0 .. 8 | 1 | F (µN)
drsnik: q | 1,5 .. 4 | 0,5 | 2 | charge of each bead in units of 10⁻¹⁰ As
f: 0,9*q^2/x^2 | modra | 0,3 .. 3
f: 2,94 | oranžna črtkano
točka: sqrt(90*q*q/294); 2,94
napis: 2,6; 2,94 | weight | nad | oranžna
napis: sqrt(90*q*q/700) + 0,15; 7 | electric force | desno | modra
podnapis: charge {q:.1}·10⁻¹⁰ As: the bead hovers at r = {sqrt(90*q*q/294):.2} cm
:::

### Example 4: now it's your turn

The balls from Example 1 attracted each other with a force of $1.0\,\mathrm{mN}$ at a distance of $12\,\mathrm{cm}$. Now we double the charge on one ball and increase the distance between the centres to $24\,\mathrm{cm}$. What is the new force?

**Podatki:** $F = 1.0\,\mathrm{mN}$, $r = 12\,\mathrm{cm}$, new distance $r' = 24\,\mathrm{cm}$, one charge is doubled
**Iščemo:** the new force $F'$

:::formula
$F = \dfrac{e_1 e_2}{4\pi\varepsilon_0 r^2}$: $F$ is proportional to $e_1$ and inversely proportional to $r^2$
:::

**Rešitev:**

1. The doubled charge doubles the force (factor $2$).
2. The distance is twice as large, so $r^2$ is four times as large and the force four times smaller (factor $\frac{1}{4}$).
3. Now multiply the old force by both factors yourself.

:::premisli
What is the new force $F'$?
---
$F' = 1.0\,\mathrm{mN} \cdot 2 \cdot \dfrac{1}{4} = 0.50\,\mathrm{mN}$. There was no need to convert to metres, because we compared ratios.
:::

## Pogoste napake

- **Distance without the square.** If you think that at twice the distance the force is half as large, you have forgotten about $r^2$. The force drops to a quarter, and at three times the distance to a ninth.
- **Centimetres in the formula.** If you put in $r = 12$ instead of $0.12\,\mathrm{m}$, you get a force $10\,000$ times too small, because the distance is squared. The constant $9.0 \cdot 10^9$ is written with metres.
- **The sign of the charge in the formula.** If you put in $-4.0 \cdot 10^{-8}$, you get a negative “force” and conclude that it is smaller. Calculate the magnitude of the force with the magnitudes of the charges, and determine the direction from the rule: like charges repel, unlike charges attract.
- **“The larger charge pushes harder.”** It is wrong to think that a balloon with a large charge acts on a small ball with a larger force than the ball does on it. The forces are equal in size and opposite; the ball just moves more because it is lighter.
- **“Rubbing creates charge.”** During rubbing electrons only pass from one body to another. The bodies get equally large charges of opposite signs, and the total charge remains zero.

## Povzetek

- Charge is positive or negative. Like charges repel, unlike charges attract.
- Charge is conserved; during rubbing electrons are only transferred. The unit is $\mathrm{As}$ (coulomb), the elementary charge $e_0 = 1.6 \cdot 10^{-19}\,\mathrm{As}$, $e = N e_0$.
- Coulomb's law: $F = \dfrac{e_1 e_2}{4\pi\varepsilon_0 r^2}$, $\dfrac{1}{4\pi\varepsilon_0} \approx 9.0 \cdot 10^9\,\mathrm{N\,m^2/(As)^2}$, $r$ in metres.
- Twice the distance gives a force four times smaller; twice the charge gives twice the force.
- The forces on the two charges are equal in size and opposite. The electric force is much stronger than the gravitational one, but it cancels out between neutral bodies.

## Drugače: Na sliki

Where does the square in the denominator come from? Imagine lines coming out of the charge in all directions, showing its influence. In the picture there are eight. On the inner circle eight lines are spread over a circumference of $2\pi r$, on the outer one over a circumference of $4\pi r$, so there they are half as dense.

:::risba skica
opis: A positive charge at the centre, with eight lines coming out of it evenly in all directions. Around the charge there are two circles, the inner with radius r and the outer with radius 2r. The same lines are twice as far apart on the outer circle as on the inner one.
območje: -3,6; -3,6 .. 3,6; 3,6
enota: 40
krog: 0; 0 | 1,5 | siva črtkano
krog: 0; 0 | 3 | siva črtkano
puščica: 0,4; 0 -> 3,4; 0
puščica: -0,4; 0 -> -3,4; 0
puščica: 0; 0,4 -> 0; 3,4
puščica: 0; -0,4 -> 0; -3,4
puščica: 0,28; 0,28 -> 2,4; 2,4
puščica: -0,28; 0,28 -> -2,4; 2,4
puščica: 0,28; -0,28 -> 2,4; -2,4
puščica: -0,28; -0,28 -> -2,4; -2,4
krog: 0; 0 | 0,3 | oranžna
napis: 0; 0 | + | sredina | debelo
napis: 1,5; 0 | r | nad desno
napis: 3; 0 | 2r | nad desno
podnapis: The same lines at twice the distance: in the plane half as dense, in space a quarter as dense.
:::

In space the lines pierce a sphere, not a circle. A sphere of radius $2r$ has four times the surface area of a sphere of radius $r$, so only a quarter of the lines fall on each square centimetre. In this way the influence of the charge is “diluted” with the square of the distance. The light of a small bulb fades in the same way as you move away from it.

## Drugače: Bolj natančno

**Force as a vector.** The force acts along the line joining the charges. If several other charges act on a charge, we calculate each force separately and add them as vectors. The electric force is **long-range**: it weakens with distance but never disappears completely.

**Matter between the charges.** The formula holds for charges in empty space, and almost equally in air. In water the force between charges is about $80$ times smaller, because the water molecules turn towards the charges and partly screen them. That is why water is so good at breaking salt crystals up into ions.

**The size of the unit.** A charge of $1\,\mathrm{As}$ is enormous. Two bodies with this charge at a distance of $1\,\mathrm{m}$ would repel each other with a force of about $9 \cdot 10^9\,\mathrm{N}$, which is the weight of almost a million tonnes. In rubbing, bodies get charges of the order of a few $10^{-8}$ to $10^{-6}\,\mathrm{As}$.

**Fractions of the elementary charge.** Quarks, which make up the proton and the neutron, have a charge of $\tfrac{1}{3}e_0$ or $\tfrac{2}{3}e_0$ (with a sign). But we do not find them on their own, so every free particle has a whole number of elementary charges.

## Preveri se

? Which statement is correct?
- When a balloon is rubbed against hair, new negative charge is created.
~ Charge is not created. Electrons only pass from the hair to the balloon, and the total charge stays the same.
- A larger charge acts on a smaller one with a greater force than the smaller one on it.
~ By Newton's third law the forces are equal in size; both charges appear in the formula together, as a product.
+ If you double both charges and also double the distance, the force stays the same.
- A body can have a charge of $0.8 \cdot 10^{-19}\,\mathrm{As}$.
~ This is half the elementary charge. Every charge is a whole number of elementary charges $1.6 \cdot 10^{-19}\,\mathrm{As}$.
> The product of the charges increases by a factor of $2 \cdot 2 = 4$, and $r^2$ also by a factor of $4$, so the force does not change. The other statements are wrong: charge is not created, the forces on the two charges are equal in size, and a charge is a whole number of elementary charges.

? Compare the forces between pairs of charges. Order the pairs from the largest to the smallest force ($e$ is some charge, $r$ some distance).
1. charges $3e$ and $3e$ at distance $r$
2. charges $4e$ and $e$ at distance $r$
3. charges $4e$ and $4e$ at distance $3r$
4. charges $e$ and $e$ at distance $3r$
> The force is proportional to the product of the charges and inversely proportional to $r^2$. Compared with the pair $e$, $e$ at distance $r$ the forces are: $9$; $4$; $\frac{16}{9} \approx 1.78$ and $\frac{1}{9}$.

? After being rubbed against hair a balloon has a charge of $-4.8 \cdot 10^{-8}\,\mathrm{As}$. How many excess electrons did it receive?
= 3.0·10^11 | 0.1·10^11
~ 3.3·10^-12 | You divided the wrong way round: $N = \dfrac{e}{e_0}$, you divide the charge of the balloon by the elementary charge.
~ 7.7·10^-27 | You multiplied the charges. You get the number of electrons by dividing $N = \dfrac{e}{e_0}$.
> $N = \dfrac{4.8 \cdot 10^{-8}}{1.6 \cdot 10^{-19}} = 3.0 \cdot 10^{11}$ electrons.

? The charges $+2.0 \cdot 10^{-6}\,\mathrm{As}$ and $-2.0 \cdot 10^{-6}\,\mathrm{As}$ are $20\,\mathrm{cm}$ apart. What is the magnitude of the force between them?
= 0.90 N | 0.01
~ -0.90 | You put in the sign of the charge. The magnitude of the force is positive; you state separately, from the signs, that the force is attractive.
~ 0.18 | You did not square the distance. The denominator contains $r^2$.
~ 9·10^-5 | You put in $r = 20$ instead of $0.20\,\mathrm{m}$.
> $F = 9.0 \cdot 10^9 \cdot \dfrac{2.0 \cdot 10^{-6} \cdot 2.0 \cdot 10^{-6}}{0.20^2} = 0.90\,\mathrm{N}$. The charges are unlike, so the force is attractive.

? The graph shows the force between two charges against distance. Read the force at $r = 3\,\mathrm{cm}$ from the graph and calculate the force at $r = 12\,\mathrm{cm}$.
:::risba graf
opis: Graph of the force F in millinewtons against the distance r in centimetres between two charges. The curve falls from the top edge towards the right. The values have to be read from the grid.
x: 0 .. 8 | 1 | r (cm)
y: 0 .. 10 | 1 | F (mN)
f: 36/x^2 | modra | 1,9 .. 7
:::
= 0.25 mN | 0.02
~ 1.0 | The distance is four times larger, so the force is $4^2 = 16$ times smaller, not just four times.
> From the graph: at $3\,\mathrm{cm}$ we have $F = 4\,\mathrm{mN}$. At $12\,\mathrm{cm}$ the distance is four times larger and the force $16$ times smaller: $\dfrac{4}{16} = 0.25\,\mathrm{mN}$.

? Nik is calculating the force between the charges $1.0 \cdot 10^{-6}\,\mathrm{As}$ and $4.0 \cdot 10^{-6}\,\mathrm{As}$ at a distance of $3.0\,\mathrm{cm}$. Step 1: $r = 0.030\,\mathrm{m}$. Step 2: $F = 9.0 \cdot 10^9 \cdot \dfrac{4.0 \cdot 10^{-12}}{0.030} = 1.2\,\mathrm{N}$. Step 3: the charges are like, so the force is repulsive. A classmate gets a different result. In which step did Nik make a mistake?
- Step 1
~ The conversion $3.0\,\mathrm{cm} = 0.030\,\mathrm{m}$ is correct.
+ Step 2
- Step 3
~ Both charges are positive, so the force is indeed repulsive.
- None
~ The mistake is in the denominator: the distance has to be squared.
> The square is missing in the denominator: $r^2 = 9.0 \cdot 10^{-4}\,\mathrm{m^2}$, so $F = 9.0 \cdot 10^9 \cdot \dfrac{4.0 \cdot 10^{-12}}{9.0 \cdot 10^{-4}} = 40\,\mathrm{N}$.

? After jumping on a trampoline with a safety net, Lina's hair stands on end and spreads out. Why?
+ Because the hairs have been charged with the same kind of charge and repel each other.
- Because the air pushed them up during the jumping and they stay there.
~ Air pushes the hair only during motion; when Lina stands still, without charge it would fall back.
- Because the hairs become charged with opposite charges and attract each other.
~ Hairs that attract each other would stick together, not spread out.
- Because the hairs become neutral and nothing holds them together any more.
~ Neutral hairs do not act on each other with an electric force, so they would stay as they were.
> When she rubs against the surface, electrons pass between Lina and the surface, and the charge spreads over her body and hair. All the hairs get a charge of the same sign, so they repel each other and spread out.

:::simboli
F | magnitude of the electric force | F = \dfrac{e_1 e_2}{4\pi\varepsilon_0 r^2} | N
e | electric charge | e = N e_0 | As | also the coulomb, C
e_1, e_2 | the charges between which the force acts | | As
r | distance between the charges (centres) | | m
\varepsilon_0 | permittivity of free space (electric constant) | | (As)^2/(N\,m^2) | $8.85 \cdot 10^{-12}$
\pi | the number pi | | – | $3.14$
e_0 | elementary charge | | As | $1.6 \cdot 10^{-19}$
N | number of elementary charges (excess electrons) | N = \dfrac{e}{e_0} | – | do not confuse it with the unit newton (N)
F_e | electric force between the electron and the proton | F_e = \dfrac{e_0^2}{4\pi\varepsilon_0 r^2} | N
F_g | gravitational force (in Example 3 the weight of the bead) | | N
G | gravitational constant | | N\,m^2/kg^2 | $6.67 \cdot 10^{-11}$
m_e | mass of the electron | | kg
m_p | mass of the proton | | kg
m | mass of the bead | | kg
g | gravitational acceleration | | m/s^2 | $9.8$
F' | new force | | N
r' | new distance | | m
:::

<<RACUN
vrednost: 9*10^9*(5*10^-8)^2/0.10^2 | 0.00225
vrednost: 9*10^9*(5*10^-8)^2/0.20^2 | 0.00056
vrednost: 2.24/16 | 0.14
vrednost: 225/30^2 | 0.25
vrednost: 3.2*10^-18/(1.6*10^-19) | 20
vrednost: 9*10^9*(4*10^-8)^2/0.120^2 | 0.0010
vrednost: 4.8*10^-8/(1.6*10^-19) | 3.0*10^11
vrednost: 1.6*10^-19/(4.8*10^-8) | 3.3*10^-12
vrednost: 4.8*10^-8*1.6*10^-19 | 7.7*10^-27
vrednost: 9*10^9*(1.6*10^-19)^2/(5.3*10^-11)^2 | 8.2*10^-8
vrednost: 6.67*10^-11*9.1*10^-31*1.67*10^-27/(5.3*10^-11)^2 | 3.6*10^-47
vrednost: 8.2*10^-8/(3.6*10^-47) | 2.3*10^39
vrednost: 3.0*10^-7*9.8 | 2.94*10^-6
vrednost: 9*10^9*(2.0*10^-10)^2/(2.94*10^-6) | 1.22*10^-4
vrednost: sqrt(9*10^9*(2.0*10^-10)^2/(2.94*10^-6)) | 0.011
vrednost: 2*sqrt(9*10^9*(2.0*10^-10)^2/(2.94*10^-6))*100 | 2.21
vrednost: sqrt(90*1.5^2/294) | 0.83
vrednost: 225/10^2/2 | 1.1
vrednost: 1.0*2/4 | 0.50
vrednost: 16/9 | 1.78
vrednost: 9*10^9*(2*10^-6)^2/0.20^2 | 0.90
vrednost: 4/16 | 0.25
vrednost: 9*10^9*1*10^-6*4*10^-6/0.030^2 | 40
>>
