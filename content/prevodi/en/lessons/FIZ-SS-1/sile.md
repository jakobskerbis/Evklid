---
izvirnik: a5baa4e5dc22
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Your phone is lying on the table, plugged into its charger. Your classmate Jaka claims: “If the cable pulls the phone with a force of $3\,\mathrm{N}$ and you push it with your finger with a force of $4\,\mathrm{N}$, the total force of the cable and the finger is always $7\,\mathrm{N}$.”

Is he right? It depends on **where** the forces point. If they point in the same direction, yes. If they point in opposite directions, only $1\,\mathrm{N}$ is left. And if they are perpendicular, we get neither $7$ nor $1$, but $5\,\mathrm{N}$.

How do we know? You have already solved a similar problem with velocities: the velocity of a boat and the velocity of the river added up like arrows. Forces work in a very similar way, but with some important differences. Once you know them, you can say how strongly the propellers must hold a drone in the wind, how hard the cable really pulls the phone along the table and how strongly the table still supports it then.

## Razlaga

**What a force is.** A force is the **action of one body on another**. By exerting a force, a body changes the velocity of another body or deforms it (compresses, bends or stretches it). We measure force with a **dynamometer** (a newton meter), which is a spring with a scale: a larger force stretches the spring more. The unit is the **newton** ($\mathrm{N}$). To get a feel for the size: a phone lying on your palm presses on it with a force of about $2\,\mathrm{N}$.

**Like velocity, but not quite.** Force is a **vector**, just like velocity: it has a magnitude and a direction, and we draw it as an arrow. The length of the arrow gives the magnitude (to a chosen scale, e.g. $1\,\mathrm{cm}$ for $1\,\mathrm{N}$), and the direction of the arrow gives the direction of the force. Differences between force and velocity:

| | velocity | force |
|---|---|---|
| what it describes | how the body moves | how another body acts on it |
| how many there are | a body has one velocity | several forces act on it at once |
| where the arrow starts | from the body | the **point of application** (where the force acts) |
| when it is zero | zero velocity: the body is at rest | zero sum of forces: the body is at rest or moves uniformly in a straight line (more on this in Newton's laws) |

The last row is surprising. The phone on the table is at rest, yet at least two forces act on it. The sum of all the forces on it is zero.

**Types of force.** For every force you must be able to say **which body** causes it. We distinguish two groups:

- **Non-contact forces** act without touching. **Weight** $F_\mathrm{g}$ is the force with which the Earth attracts a body. About $9.81\,\mathrm{N}$ acts on every kilogram of mass; we denote this number by $g$, so $F_\mathrm{g} = m\,g$. This is the same $g$ (gravitational acceleration) as in free fall, because $1\,\mathrm{N/kg} = 1\,\mathrm{m/s^2}$. It points vertically downwards. This group also includes the **magnetic force** (a magnetic phone holder in a car) and the **electric force** (a rubbed balloon attracts hair).
- **Contact forces** act only when bodies touch. The **normal force** of a surface acts perpendicularly out of the surface (the table holds up the phone). The **force of a rope** or cable always pulls along the rope. The **spring force** acts when we compress or stretch a spring. **Friction** opposes sliding along a surface. **Air resistance** or water resistance opposes motion through a substance.

Careful: weight is not mass. Mass ($\mathrm{kg}$) tells you how much matter there is in a body, while weight ($\mathrm{N}$) is the force with which the Earth pulls it.

:::premisli
On the Moon $g$ is about six times smaller than on Earth. What happens to the mass and what happens to the weight of a phone that an astronaut takes to the Moon?
---
The mass stays the same, because the phone still contains the same amount of matter. The weight drops to about one sixth, because $F_\mathrm{g} = m\,g$ and $g$ has decreased.
:::

**Composition of forces.** Several forces acting on the same body can be replaced by a single one, the **resultant** $\vec F_\mathrm{r}$. The resultant has the same effect as all the forces together. The rules are the same as for velocities:

- we add forces in the same direction: $3\,\mathrm{N} + 4\,\mathrm{N} = 7\,\mathrm{N}$;
- we subtract opposite forces: $4\,\mathrm{N} - 3\,\mathrm{N} = 1\,\mathrm{N}$, and the resultant points in the direction of the larger one;
- for perpendicular forces we use Pythagoras' theorem:

$$F_\mathrm{r} = \sqrt{F_1^2 + F_2^2}$$

For an arbitrary angle we draw a **parallelogram**: we draw both forces from the same point of application and complete the parallelogram, and the resultant is its diagonal from the point of application. The larger the angle between the forces, the smaller the resultant. It lies somewhere between the difference and the sum of the magnitudes.

An experiment shows that the rule really holds. We attach three dynamometers to a metal ring and pull them in three directions until the ring is at rest. We draw the forces we read off to scale from the same point of application. The diagonal of the parallelogram spanned by two of them is, within experimental error, as long as the third force and points in exactly the opposite direction. The resultant of the first two is therefore indeed the diagonal, because the third force balances it exactly.

Why the diagonal? The parallelogram is the same thing as the “tail to tip” rule for velocities: the side of the parallelogram that starts at the tip of $F_1$ (in the picture, at a right angle, the vertical one on the right) is the force $F_2$ moved to the tip of $F_1$. So the diagonal is the path from the tail of the first arrow to the tip of the second.

:::risba graf
opis: Composition of the forces F₁ = 3 N to the right and F₂ = 4 N at an angle of {t}° to F₁. The dashed sides complete the parallelogram; the resultant Fᵣ is its diagonal and measures {sqrt(25+24*cos(t*pi/180)):.1} N. In the app you change the angle between the forces with a slider.
x: -5 .. 8 | 1 | x (N)
y: -1 .. 5 | 1 | y (N)
enako: da
drsnik: t | 10 .. 170 | 10 | 90 | angle between the forces in degrees
črta: 3; 0 -> 3 + 4*cos(t*pi/180); 4*sin(t*pi/180) | siva črtkano
črta: 4*cos(t*pi/180); 4*sin(t*pi/180) -> 3 + 4*cos(t*pi/180); 4*sin(t*pi/180) | siva črtkano
puščica: 0; 0 -> 3; 0 | F_1 | pod | modra debelo
puščica: 0; 0 -> 4*cos(t*pi/180); 4*sin(t*pi/180) | | | zelena debelo
puščica: 0; 0 -> 3 + 4*cos(t*pi/180); 4*sin(t*pi/180) | | | oranžna debelo
napis: 4*cos(t*pi/180); 4*sin(t*pi/180) | F_2 | nad levo
napis: 3 + 4*cos(t*pi/180); 4*sin(t*pi/180) | F_r | nad
podnapis: Angle between the forces {t}°, resultant {sqrt(25+24*cos(t*pi/180)):.1} N
:::

In the app, move the slider for the angle between the forces $F_1 = 3\,\mathrm{N}$ and $F_2 = 4\,\mathrm{N}$. The picture shows a right angle and a resultant of $5.0\,\mathrm{N}$. As the angle grows, the resultant gets smaller and smaller: at $120^\circ$ on the slider you read about $3.6\,\mathrm{N}$ (you get the same in your notebook if you draw the parallelogram to scale and measure the diagonal with a ruler). Challenge: first estimate at which angle the resultant will be about $4\,\mathrm{N}$, then check with the slider (close to $110^\circ$). At $0^\circ$ and $180^\circ$ all three arrows would lie on the same line: there you get $7.0\,\mathrm{N}$ and only $1.0\,\mathrm{N}$ respectively. So Jaka was right in just one special case. You can also try this in the simulation below (“Composition and resolution of forces”).

**Equilibrium.** If the resultant is zero, we say that the forces are in **equilibrium**. The converse also holds: the resultant acting on a body at rest is zero. For the phone on the table: the weight points down, the normal force equally strongly up. A picture like this, showing all the forces on one body, is called a **force diagram**.

:::risba skica
opis: Force diagram for a phone lying on a table. From the middle of the phone the weight arrow F g = 1.7 N points vertically downwards; it is caused by the Earth at a distance. From the contact with the table (the bottom face of the phone) an equally long arrow of the normal force F pod = 1.7 N points vertically upwards; it is caused by the table through contact. For clarity the arrows are drawn side by side; the dots mark the points of application.
območje: -4; -3 .. 4; 3
enota: 38
pravokotnik: -3; -0,5 .. 3; 0 | siva ozadje
pravokotnik: -1,2; 0 .. 1,2; 0,6 | modra
puščica: -0,4; 0,3 -> -0,4; -2,2 | F_g = 1,7 N | levo | rdeča debelo
puščica: 0,4; 0 -> 0,4; 2,5 | F_{sur} = 1,7 N | desno | zelena debelo
točka: -0,4; 0,3
točka: 0,4; 0
napis: 1,5; -0,9 | table | desno
podnapis: The weight (Earth) and the normal force (table) are equal in size and opposite, so the resultant is zero. The dot is the point of application.
:::

**Resolution of forces.** This goes the other way: we replace one force with two **components** in chosen directions, usually the horizontal $F_x$ and the vertical $F_y$. You know this too: with a horizontal throw you split the velocity into $v_x$ and $v_y$. The components are the two shorter sides of a right-angled triangle, and the force is the hypotenuse.

For the calculation we need trigonometric functions in a right-angled triangle. The **adjacent** side lies next to the angle, the **opposite** side lies across from it. The **cosine** of an angle is the ratio of the adjacent side to the hypotenuse, the **sine** is the ratio of the opposite side to the hypotenuse, and the **tangent** is the ratio of the opposite side to the adjacent side (it gives us the angle from the opposite and adjacent sides). In the familiar triangle with shorter sides $3$ and $4$ and hypotenuse $5$, for the angle next to the side $3$: $\cos\alpha = \frac{3}{5} = 0.6$, $\sin\alpha = \frac{4}{5} = 0.8$ and $\tan\alpha = \frac{4}{3}$, so $\alpha \approx 53^\circ$. Your calculator must be in degree mode (DEG). In RAD mode, for $\cos 30^\circ$ you get the wrong number $0.15$ instead of $0.87$.

:::risba skica
opis: Right-angled triangle of forces. The hypotenuse is the force F, which points from the bottom left vertex obliquely upwards at an angle alpha above the horizontal. The horizontal side next to the angle is the adjacent side and measures F cos alpha. The vertical side on the right, across from the angle, is the opposite side and measures F sin alpha. The angle alpha is marked with an arc.
območje: -0,5; -0,8 .. 6; 2,6
enota: 44
puščica: 0; 0 -> 3; 2 | F (hypotenuse) | nad levo | oranžna debelo
črta: 0; 0 -> 3; 0 | modra debelo
črta: 3; 0 -> 3; 2 | zelena debelo
pravikot: 3; 0 | 0; 0 | 3; 2
črta: 0,8; 0 -> 0,792; 0,111 -> 0,769; 0,221 -> 0,731; 0,325 -> 0,666; 0,444 | siva
napis: 0,85; 0,2 | α | desno
napis: 1,5; 0 | adjacent: F cos α | pod
napis: 3; 1 | opposite: F sin α | desno
podnapis: Cosine goes with the side next to the angle, sine with the side opposite the angle.
:::

If a force $F$ makes an angle $\alpha$ with the horizontal, then:

$$F_x = F\cos\alpha$$

$$F_y = F\sin\alpha$$

Cosine goes with the side that **lies next to the angle**. Check: $F_x^2 + F_y^2 = F^2$.

:::risba graf
opis: The cable force F = 2 N at an angle of {a}° above the horizontal and its components: the horizontal one measures {2*cos(a*pi/180):.2} N, the vertical one {2*sin(a*pi/180):.2} N. The dashed lines from the tip of the force to the axes are sides of a rectangle. In the app you change the angle with a slider.
x: -0,5 .. 3 | 0,5 | x (N)
y: -0,5 .. 2,5 | 0,5 | y (N)
enako: da
drsnik: a | 5 .. 85 | 5 | 30 | angle of the cable above the horizontal in degrees
črta: 2*cos(a*pi/180); 0 -> 2*cos(a*pi/180); 2*sin(a*pi/180) | siva črtkano
črta: 0; 2*sin(a*pi/180) -> 2*cos(a*pi/180); 2*sin(a*pi/180) | siva črtkano
puščica: 0; 0 -> 2*cos(a*pi/180); 0 | | | modra debelo
puščica: 0; 0 -> 0; 2*sin(a*pi/180) | | | zelena debelo
puščica: 0; 0 -> 2*cos(a*pi/180); 2*sin(a*pi/180) | | | oranžna debelo
napis: 2*cos(a*pi/180); 0 | F_x | pod desno
napis: 0; 2*sin(a*pi/180) | F_y | nad levo
napis: 2*cos(a*pi/180); 2*sin(a*pi/180) | F | nad desno
podnapis: Angle {a}°: horizontally {2*cos(a*pi/180):.2} N, vertically {2*sin(a*pi/180):.2} N
:::

The picture shows a force of $2.0\,\mathrm{N}$ at $30^\circ$: the horizontal component is $1.73\,\mathrm{N}$, the vertical one $1.00\,\mathrm{N}$. In the app, use the slider to raise the cable towards $90^\circ$ and watch which component grows and which shrinks. The components are equal at $45^\circ$, because there the equation $\cos\alpha = \sin\alpha$ holds.

:::premisli
A cable pulls a phone at an angle of $30^\circ$ above the table. Is the horizontal component, which pulls the phone along the table, larger or smaller than $\frac{1}{2}$ of the whole force? What happens if you hold the cable more and more steeply?
---
Larger: $\cos 30^\circ \approx 0.87$, so about $87\,\%$ of the force acts horizontally. With a steeper cable the horizontal component gets smaller and the vertical one grows. At $90^\circ$ the cable only lifts the phone.
:::

## Rešeni primeri

### Example 1: a phone on a table

The manufacturer states that the iPhone 16 has a mass of $170\,\mathrm{g}$. The phone is lying on a table. Which forces act on it and how large are they? What is the resultant?

**Podatki:** $m = 170\,\mathrm{g} = 0.17\,\mathrm{kg}$, $g = 9.81\,\mathrm{m/s^2}$, the phone is at rest
**Iščemo:** weight $F_\mathrm{g}$, normal force $F_\mathrm{sur}$, resultant $F_\mathrm{r}$

:::formula
$F_\mathrm{g} = m\,g$; in equilibrium $F_\mathrm{r} = 0$
:::

**Rešitev:**

1. The mass in kilograms: $170\,\mathrm{g} = 0.17\,\mathrm{kg}$, because we calculate in base units.
2. The weight (force of the Earth, at a distance): $F_\mathrm{g} = 0.17\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2} \approx 1.7\,\mathrm{N}$, downwards.
3. The normal force (contact force, exerted by the table): the phone is at rest, so it must be equal in size and opposite, $F_\mathrm{sur} \approx 1.7\,\mathrm{N}$ upwards (see the force diagram above).
4. We subtract the opposite forces: $F_\mathrm{r} = 0$.
5. Answer: the weight $1.7\,\mathrm{N}$ acts downwards and the force of the table $1.7\,\mathrm{N}$ acts upwards; the resultant is zero.

### Example 2: two cables on a tablet

Two cables pull a tablet on a table: the charging cable with a force of $3.0\,\mathrm{N}$ towards the east, the headphone cable with a force of $4.0\,\mathrm{N}$ towards the north. What is the resultant of the two cable forces and in which direction does it point?

**Podatki:** $F_1 = 3.0\,\mathrm{N}$ (east), $F_2 = 4.0\,\mathrm{N}$ (north), angle between the forces $90^\circ$
**Iščemo:** the magnitude of the resultant of the cable forces $F_\mathrm{r}$ and the angle $\varphi$ relative to east

:::formula
$F_\mathrm{r} = \sqrt{F_1^2 + F_2^2}$, $\tan\varphi = \dfrac{F_2}{F_1}$
:::

**Rešitev:**

1. The forces are perpendicular, so Pythagoras' theorem applies: $F_\mathrm{r} = \sqrt{3.0^2 + 4.0^2}\,\mathrm{N} = 5.0\,\mathrm{N}$.
2. Direction: in the right-angled triangle $\tan\varphi = \dfrac{4.0}{3.0} \approx 1.33$, so $\varphi \approx 53^\circ$ (the $\tan^{-1}$ key on your calculator).
3. Answer: the resultant of the two cable forces is $5.0\,\mathrm{N}$ and points $53^\circ$ from east towards north. Jaka's claim about $7\,\mathrm{N}$ does not hold here.

### Example 3: a cable at an angle (two steps)

A phone with a mass of $0.20\,\mathrm{kg}$ is lying on a table. The charging cable pulls it with a force of $2.0\,\mathrm{N}$ at an angle of $30^\circ$ above the horizontal, but the phone does not lift off the table. What are the components of the cable force? With what force does the table support the phone?

**Podatki:** $m = 0.20\,\mathrm{kg}$, $F = 2.0\,\mathrm{N}$, $\alpha = 30^\circ$, $g = 9.81\,\mathrm{m/s^2}$, the phone stays on the table
**Iščemo:** $F_x$, $F_y$ and the normal force $F_\mathrm{sur}$

:::formula
$F_x = F\cos\alpha$, $F_y = F\sin\alpha$; vertically: $F_\mathrm{sur} = F_\mathrm{g} - F_y$
:::

**Rešitev:**

1. The horizontal component lies next to the angle, so we use cosine: $F_x = 2.0\,\mathrm{N} \cdot \cos 30^\circ \approx 1.7\,\mathrm{N}$.
2. The vertical component is the opposite side, so we use sine: $F_y = 2.0\,\mathrm{N} \cdot \sin 30^\circ = 1.0\,\mathrm{N}$.
3. Weight of the phone: $F_\mathrm{g} = 0.20\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2} \approx 2.0\,\mathrm{N}$.
4. Vertically the phone is in equilibrium: $F_y$ and $F_\mathrm{sur}$ act upwards, the weight acts downwards. Therefore $F_\mathrm{sur} = 2.0\,\mathrm{N} - 1.0\,\mathrm{N} = 1.0\,\mathrm{N}$.
5. Answer: the cable pulls horizontally with $1.7\,\mathrm{N}$ and lifts with $1.0\,\mathrm{N}$; the table therefore supports the phone with only about $1.0\,\mathrm{N}$, which is half its weight. Whether the phone stays in place or slides along the table depends on friction; we will deal with that later.

### Example 4: your turn

A drone flies forwards by tilting. The force of the propellers is $5.0\,\mathrm{N}$ and makes an angle of $20^\circ$ with the **vertical**. What is the vertical component, which keeps the drone in the air, and what is the horizontal one, which drives it forwards?

**Podatki:** $F = 5.0\,\mathrm{N}$, angle with the vertical $\beta = 20^\circ$
**Iščemo:** $F_y$ and $F_x$

:::formula
The component next to the angle: $F\cos\beta$; the opposite component: $F\sin\beta$
:::

**Rešitev:**

1. The angle is measured from the vertical, so the **vertical** component lies next to the angle: $F_y = F\cos\beta$.
2. The horizontal one is the opposite side: $F_x = F\sin\beta$.
3. Substitute and calculate yourself, then check:

:::premisli
What are $F_y = 5.0\,\mathrm{N} \cdot \cos 20^\circ$ and $F_x = 5.0\,\mathrm{N} \cdot \sin 20^\circ$?
---
$F_y \approx 4.7\,\mathrm{N}$ and $F_x \approx 1.7\,\mathrm{N}$. Check: $4.7^2 + 1.7^2 \approx 25$, which is $5.0^2$.
:::

## Pogoste napake

- **Always adding the magnitudes.** “$3\,\mathrm{N}$ and $4\,\mathrm{N}$ is $7\,\mathrm{N}$” holds only for forces in the same direction. Force is a vector, so the direction counts too. For perpendicular forces the resultant is $5\,\mathrm{N}$, for opposite forces $1\,\mathrm{N}$. Draw the arrows first.
- **“The body is at rest, so no force acts on it.”** Weight and the normal force act on a phone on a table. Being at rest means that the **resultant** is zero, not that there are no forces. For every body that something is touching, look for the contact forces first, then add the weight.
- **Adding the components to get the force.** For a force of $2.0\,\mathrm{N}$ at $30^\circ$ the components are $1.7\,\mathrm{N}$ and $1.0\,\mathrm{N}$; their sum $2.7\,\mathrm{N}$ is larger than the force. The components are the two shorter sides of a right-angled triangle, so $F_x^2 + F_y^2 = F^2$ holds.
- **Swapping sine and cosine.** Cosine always goes with the side **next to the angle**. If the angle is measured from the vertical, the cosine goes with the vertical component, not the horizontal one. Before calculating, draw the triangle and mark the angle.
- **Weight and mass are the same thing.** Mass is in $\mathrm{kg}$, weight in $\mathrm{N}$. A phone with a mass of $0.17\,\mathrm{kg}$ has a weight of $1.7\,\mathrm{N}$, not $0.17\,\mathrm{N}$.

## Povzetek

- A force is the action of one body on another; it is a vector with a magnitude, a direction and a point of application. The unit is the newton ($\mathrm{N}$), and we measure it with a dynamometer.
- Non-contact forces: weight $F_\mathrm{g} = m\,g$, magnetic, electric. Contact forces: normal force (perpendicular to the surface), force of a rope (along the rope), spring force, friction, resistance.
- The resultant replaces all the forces: we add those in the same direction, subtract those in opposite directions, use $F_\mathrm{r} = \sqrt{F_1^2 + F_2^2}$ for perpendicular ones, and otherwise use a parallelogram.
- The resultant lies between the difference and the sum of the magnitudes of the forces; a larger angle between the forces means a smaller resultant.
- Equilibrium: the resultant is zero, and the body can be at rest even though forces act on it.
- Resolution: $F_x = F\cos\alpha$, $F_y = F\sin\alpha$, if $\alpha$ is the angle with the horizontal; cosine goes with the side next to the angle.

## Drugače: Na sliki

Draw the force as an arrow to the scale $1\,\mathrm{cm} \Rightarrow 1\,\mathrm{N}$.

**Composition (“tail to tip”).** Draw $F_1 = 3\,\mathrm{N}$ as an arrow of length $3\,\mathrm{cm}$ to the right. Move the tail of the arrow $F_2 = 4\,\mathrm{N}$ (of length $4\,\mathrm{cm}$), pointing up, to its tip. The resultant is the arrow from the tail of the first to the tip of the second. Measure it with a ruler: $5\,\mathrm{cm}$, so $5\,\mathrm{N}$.

:::risba skica
opis: Composition of two perpendicular forces on a grid where one square means 1 N. The arrow F₁ = 3 N points three squares to the right. At its tip starts the arrow F₂ = 4 N, which points four squares up. The resultant Fᵣ is the arrow from the start of the first to the tip of the second.
območje: -1; -1 .. 5; 5
enota: 44
mreža: da
puščica: 0; 0 -> 3; 0 | F_1 = 3 N | pod | modra
puščica: 3; 0 -> 3; 4 | F_2 = 4 N | desno | zelena
puščica: 0; 0 -> 3; 4 | F_r | nad levo | oranžna
točka: 0; 0
:::

**Resolution (“shadows”).** Imagine shining a light on the force from above: its shadow on the ground is the horizontal component. If you shine a light on it from the side, the shadow on the wall is the vertical component. The flatter the arrow, the longer the shadow on the ground and the shorter the one on the wall.

## Drugače: Iz vsakdanjega življenja

**A bag in two hands.** When you and your brother carry a heavy bag, each by one handle, and you are right next to each other, each of you holds about half. When you move apart, you pull the handles at a slant and each of you has to pull **harder**: only the vertical component of each person's force holds the bag up. The horizontal components of the two forces pull the handles apart and cancel out, so they do not help with carrying.

**A magnetic holder in the car.** The phone is held at the air vent. Its weight pulls it down, while the magnet pulls it horizontally towards the vent. The magnetic force itself does not hold the phone up; friction between the phone and the holder does that. That is why the phone slips on a bump if the holder is weak.

**A phone stand.** When you lean a phone on a tilted stand, the backrest does not support it vertically, but perpendicularly to the backrest. We resolve the force of the backrest into a vertical component (which carries only part of the weight) and a horizontal component, which pushes the phone away from the backrest; the bottom edge of the stand, on which the phone rests, stops it from slipping. With a steep backrest the bottom edge carries most of the weight.

## Preveri se

? Which statement is correct?
- No force acts on a phone lying at rest on a table.
~ The weight and the force of the table act on it. Because they are equal in size and opposite, the resultant is zero.
+ The magnet in a car holder acts on the phone even before touching it.
- A force is fully determined by its magnitude; the direction does not matter.
~ Force is a vector. Depending on direction, forces of $3\,\mathrm{N}$ and $4\,\mathrm{N}$ give a resultant between $1\,\mathrm{N}$ and $7\,\mathrm{N}$.
- A phone with a mass of $0.17\,\mathrm{kg}$ has a weight of $0.17\,\mathrm{N}$.
~ Mass and weight are not the same. The weight is $m\,g \approx 1.7\,\mathrm{N}$.
> The magnetic force is a non-contact force, just like weight. It does not need contact to act.

? You pull a sledge by a rope with a force of $80\,\mathrm{N}$ at an angle of $25^\circ$ above the horizontal. What is the horizontal component of the force, which pulls the sledge forwards?
= 72.5 N | 0.5
~ 33.8 | You swapped sine and cosine. The horizontal component lies next to the angle, so $F\cos\alpha$.
~ 79.3 | Your calculator was in RAD mode. Switch to degrees (DEG).
~ 80 | Not all of the force pulls horizontally, because the rope points obliquely upwards.
> $F_x = F\cos\alpha = 80\,\mathrm{N} \cdot \cos 25^\circ \approx 72.5\,\mathrm{N}$. The rest of the force lifts the sledge slightly.

? A cable pulls with a force of $10\,\mathrm{N}$ at an angle of $60^\circ$ above the horizontal. The solution in a notebook: “$F_x = 10\,\mathrm{N} \cdot \sin 60^\circ \approx 8.7\,\mathrm{N}$, $F_y = 10\,\mathrm{N} \cdot \cos 60^\circ = 5.0\,\mathrm{N}$.” Where is the mistake?
- There is no mistake, the numbers are calculated correctly.
~ The arithmetic is indeed correct, but with the wrong trigonometric function. Check which side lies next to the angle.
- The components should add up to $10\,\mathrm{N}$.
~ The components are the two shorter sides of a right-angled triangle, so they combine by Pythagoras' theorem, not by simple addition. Here their sum is $13.7\,\mathrm{N}$, more than $10\,\mathrm{N}$.
+ Sine and cosine are swapped: the horizontal component lies next to the angle, so $F_x = 10\,\mathrm{N} \cdot \cos 60^\circ = 5.0\,\mathrm{N}$.
> The angle $60^\circ$ is measured from the horizontal, so cosine belongs to the horizontal component: $F_x = 5.0\,\mathrm{N}$, $F_y \approx 8.7\,\mathrm{N}$. A steep cable lifts more than it pulls.

? On the grid one square means $1\,\mathrm{N}$. The forces $F_1$ and $F_2$ act on the same body, and the parallelogram has already been completed. Read from the drawing how many squares the resultant reaches horizontally and vertically, and calculate its magnitude in newtons.
:::risba skica
opis: A grid, one square means 1 N. From the origin F₁ points 4 squares to the right. F₂ points from the origin 2 squares to the right and 3 squares up. The dashed sides complete the parallelogram. The resultant Fᵣ points from the origin to the point 6 squares to the right and 3 squares up.
območje: -1; -1 .. 7; 4
enota: 36
mreža: da
črta: 4; 0 -> 6; 3 | siva črtkano
črta: 2; 3 -> 6; 3 | siva črtkano
puščica: 0; 0 -> 4; 0 | F_1 | pod | modra debelo
puščica: 0; 0 -> 2; 3 | F_2 | levo | zelena debelo
puščica: 0; 0 -> 6; 3 | F_r | pod desno | oranžna debelo
točka: 0; 0
:::
= 6.7 N | 0.1
~ 9 | You added the horizontal and vertical squares ($6 + 3$). The resultant is the hypotenuse: use Pythagoras' theorem.
~ 7.6 | You added the magnitudes $F_1 = 4\,\mathrm{N}$ and $F_2 \approx 3.6\,\mathrm{N}$ as if they pointed in the same direction. There is an angle between the forces.
~ 6 | You read off only the horizontal extent of the resultant and left out the vertical one.
> The resultant points $6$ squares to the right and $3$ up, so $F_\mathrm{r} = \sqrt{6^2 + 3^2}\,\mathrm{N} \approx 6.7\,\mathrm{N}$. This is less than the sum $7.6\,\mathrm{N}$, because the forces are not in the same direction.

? Two forces of $5\,\mathrm{N}$ each act on a body. Order the cases from the largest to the smallest resultant.
1. the forces point in the same direction
2. the angle between the forces is $60^\circ$
3. the forces are perpendicular
4. the angle between the forces is $120^\circ$
5. the forces point in opposite directions
> A larger angle between the forces means a smaller resultant: $10\,\mathrm{N}$; about $8.7\,\mathrm{N}$; about $7.1\,\mathrm{N}$; $5.0\,\mathrm{N}$ and $0$.

? A drone hovers in place even though the wind is blowing. The weight of the drone is $2.4\,\mathrm{N}$, and the wind pushes it horizontally with a force of $1.0\,\mathrm{N}$. How large must the force of the propellers be?
+ $2.6\,\mathrm{N}$
- $2.4\,\mathrm{N}$
~ That would be enough without wind. The propellers must balance the wind too.
- $3.4\,\mathrm{N}$
~ You added the magnitudes as if the forces pointed in the same direction. The weight and the wind force are perpendicular.
- $1.4\,\mathrm{N}$
~ We subtract only opposite forces. The weight and the wind force are perpendicular.
> The propellers must balance the resultant of the weight and the wind force: $\sqrt{2.4^2 + 1.0^2}\,\mathrm{N} = 2.6\,\mathrm{N}$. That is why a drone in the wind is tilted into the wind.

<<RACUN
vrednost: 0.17*9.81 | 1.7
vrednost: sqrt(3^2+4^2) | 5
vrednost: 180*atan(4/3)/pi | 53.13
vrednost: sqrt(3^2+4^2+2*3*4*cos(120*pi/180)) | 3.6
vrednost: 2*cos(30*pi/180) | 1.73
vrednost: 2*sin(30*pi/180) | 1
vrednost: 0.2*9.81 | 2.0
vrednost: 0.2*9.81-2*sin(30*pi/180) | 1.0
vrednost: 180*acos(-0.375)/pi | 112.0
vrednost: cos(30) | 0.15
vrednost: 80*cos(25) | 79.3
vrednost: 5*cos(20*pi/180) | 4.7
vrednost: 5*sin(20*pi/180) | 1.7
vrednost: 80*cos(25*pi/180) | 72.5
vrednost: 80*sin(25*pi/180) | 33.8
vrednost: 10*cos(60*pi/180) | 5
vrednost: 10*sin(60*pi/180) | 8.7
vrednost: sqrt(6^2+3^2) | 6.7
vrednost: 4+sqrt(2^2+3^2) | 7.6
vrednost: sqrt(2.4^2+1^2) | 2.6
vrednost: sqrt(5^2+5^2+2*5*5*cos(60*pi/180)) | 8.7
vrednost: sqrt(5^2+5^2) | 7.1
>>

:::simboli
F_\mathrm{g} | weight | F_\mathrm{g} = m\,g | N | the force with which the Earth attracts a body
m | mass | | kg
g | gravitational acceleration | | m/s^2 | approximately $9.81\,\mathrm{m/s^2}$
F_\mathrm{r} | resultant | F_\mathrm{r} = \sqrt{F_1^2 + F_2^2} | N | the formula holds for perpendicular forces
F_1, F_2 | the forces we are combining | | N
F | the force we are resolving | F = \sqrt{F_x^2 + F_y^2} | N
F_x | horizontal component of the force | F_x = F\cos\alpha | N
F_y | vertical component of the force | F_y = F\sin\alpha | N
\alpha | angle between the force and the horizontal | | °
\beta | angle between the force and the vertical | | °
\varphi | direction of the resultant relative to east | \tan\varphi = \frac{F_2}{F_1} | °
F_\mathrm{sur} | normal force | | N | perpendicularly out of the surface
:::
