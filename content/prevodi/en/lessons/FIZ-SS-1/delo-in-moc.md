---
izvirnik: 0ae1fc3da93e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the end of the 18th century the Scottish engineer James Watt was selling steam engines. Many of his customers had never had an engine before: their pumps and mills were driven by horses. They wanted to know just one thing: how many horses does this engine replace? So Watt observed a horse that walked in a circle in a mill and turned a shaft. From the force with which it pulled and the distance it walked in a minute, he defined the unit **horsepower**. Today the unit of power is named after Watt: the **watt**.

The same question comes up before every concert. The technicians Miha and Ana each lift a loudspeaker onto the stage, both equally heavy and to the same height. Miha does it in $2\,\text{s}$, Ana in $4\,\text{s}$. Did they “make the same effort”? In one respect they achieved exactly the same, in another Miha was twice as good. Physics separates these two things with two concepts: **work** and **power**. In the next topic you will derive energy from work.

## Razlaga

**1. One example from start to finish.** Miha's loudspeaker has a mass of $20\,\text{kg}$. He lifts it steadily by $s = 1.5\,\text{m}$, to the edge of the stage. Let us calculate with $g = 10\,\text{m/s}^2$. Because the loudspeaker moves uniformly, the resultant of the forces is zero: Miha holds it with a force equal to its weight, $F = m g = 200\,\text{N}$, directed upwards.

Now imagine two changes. Lifting a loudspeaker twice as heavy to the same height is like lifting two loudspeakers: the force has to do twice as much lifting. Lifting the same loudspeaker twice as high is like lifting it by $1.5\,\text{m}$ twice, again twice as much. So what the force achieves grows in proportion to the force **and** in proportion to the distance. That is why we measure it with the product. Be careful: work is not the same as the feeling of effort (see point 3). The **work** $A$ of a constant force $F$ that points in the direction of the displacement $s$ is

$$A = F \cdot s$$

For Miha's loudspeaker:

$$A = 200\,\text{N} \cdot 1.5\,\text{m} = 300\,\text{J}$$

The unit of work is the **joule** ($\text{J}$): $1\,\text{J} = 1\,\text{N} \cdot 1\,\text{m}$. This is the work of a force of $1\,\text{N}$ over a distance of $1\,\text{m}$. Ana also lifted her loudspeaker by $1.5\,\text{m}$ with a force of $200\,\text{N}$, so she too did $300\,\text{J}$ of work.

You can also draw work. On a graph of force against distance, a constant force is a horizontal line. The rectangle under it has sides $F$ and $s$, so its area is exactly the work.

:::risba graf
opis: A graph of force against distance. The force is constant, {F} N, over the distance from 0 to {s} m, so the graph is a horizontal line. The shaded rectangle under it has an area of {F*s} J, which is the work done.
x: 0 .. 3,5 | 0,5 | s [m]
y: 0 .. 450 | 50 | F [N]
drsnik: F | 100 .. 400 | 50 | 200 | force F in newtons
drsnik: s | 0,5 .. 3 | 0,5 | 1,5 | distance s in metres
lik: 0; 0 -> s; 0 -> s; F -> 0; F | oranžna
črta: 0; F -> s; F | modra debelo
napis: s/2; F/2 | A | sredina
podnapis: F = {F} N, s = {s} m: work A = F · s = {F*s} J
:::

The picture shows Miha's loudspeaker: a rectangle $200\,\text{N} \times 1.5\,\text{m}$ with an area of $300\,\text{J}$. In the app, move the force slider to $400\,\text{N}$, then return the force and move the distance to $3\,\text{m}$. Notice: both times the rectangle doubles and the work increases to $600\,\text{J}$.

**2. A force at an angle.** Ana pulls a case with a mixing desk along a corridor by its handle. The handle points obliquely upwards, while the case travels horizontally. We resolve the force into two components (you know this from the topic Forces). The horizontal component $F\cos\alpha$ points in the direction of motion and pulls the case forwards. The vertical component $F\sin\alpha$ only reduces the force with which the case presses on the floor; the case does not move in its direction, so it does not contribute to the work. Here $\alpha$ is the angle between the force and the direction of the displacement.

:::risba graf
opis: Resolving a force of 50 N that points at an angle of {a} degrees above the horizontal. The horizontal component F cos α is {50*cos(a*pi/180):.1} N, the vertical one F sin α is {50*sin(a*pi/180):.1} N. The case moves horizontally to the right; the horizontal axis is the floor.
x: 0,5 .. 10 | 1 | 
y: -2 .. 6 | 1 | 
enako: da
oznake: ne
mreža: ne
drsnik: a | 5 .. 80 | 5 | 60 | angle alpha in degrees
pravokotnik: 0,6; 0 .. 2,75; 1,2 | siva
napis: 1,68; 0,6 | case | sredina
puščica: 6,5; -1,1 -> 9,5; -1,1 | direction of motion | pod | siva
puščica: 2,8; 0 -> (2.8 + 5*cos(a*pi/180)); 0 | F cos α | pod | modra debelo
puščica: (2.8 + 5*cos(a*pi/180)); 0 -> (2.8 + 5*cos(a*pi/180)); (5*sin(a*pi/180)) | F sin α | nad desno | zelena črtkano
puščica: 2,8; 0 -> (2.8 + 5*cos(a*pi/180)); (5*sin(a*pi/180)) | | | oranžna debelo
napis: (2.8 + 5*cos(a*pi/180)); (5*sin(a*pi/180) + 0.3) | F = 50 N | nad levo
f: sqrt(1.44 - (x - 2.8)^2) * sqrt(x - 2.8 - 1.2*cos(a*pi/180)) / sqrt(x - 2.8 - 1.2*cos(a*pi/180)) | siva | 2,8 .. 4
napis: 2.8 + 1.7*cos(max(a, 30)*pi/360); 1.7*sin(max(a, 30)*pi/360) | α | sredina
podnapis: α = {a}°: F cos α = {50*cos(a*pi/180):.1} N, F sin α = {50*sin(a*pi/180):.1} N; over a distance of 8 m the force does {400*cos(a*pi/180):.0} J of work
:::

Only the horizontal component does work:

$$A = F \cdot s \cdot \cos\alpha$$

The picture shows $\alpha = 60^\circ$: of the force of $50\,\text{N}$ only $25\,\text{N}$ pulls forwards, so over a distance of $8\,\text{m}$ the work is $200\,\text{J}$ instead of $400\,\text{J}$. In the app, move the angle slider from $5^\circ$ to $80^\circ$. Notice: the arrow $F\cos\alpha$ gets shorter; at $80^\circ$ only $8.7\,\text{N}$ still pulls forwards and the work drops to $69\,\text{J}$. At $90^\circ$ the work would be zero.

Three special cases:

- $\alpha = 0^\circ$: $\cos\alpha = 1$, $A = F s$ (force in the direction of motion).
- $\alpha = 90^\circ$: $\cos\alpha = 0$, $A = 0$ (a force perpendicular to the motion does no work).
- The force points exactly opposite to the motion (e.g. friction): $A = -F s$. The angle is then $180^\circ$; the formula with the cosine gives the same, because $\cos 180^\circ = -1$. You will learn about the cosine of obtuse angles later in mathematics.

:::premisli
You pull a case with a force of $50\,\text{N}$ over the same distance, once at an angle of $30^\circ$ to the floor and once at an angle of $60^\circ$. When do you do more work, and why?
---
At an angle of $30^\circ$. Then $\cos 30^\circ \approx 0.87$, while at $60^\circ$ it is only $0.5$: at a smaller angle a larger part of the force points in the direction of motion.
:::

**3. The sign of work.** Positive work means that the force drives the motion. Negative work means that it slows it down. If the body does not move ($s = 0$), the work is zero, no matter how large the force. A technician who holds a loudspeaker above their head for five minutes gets tired, but the work done by their force on the loudspeaker is zero.

:::risba skica
opis: A case slides along the floor to the right for 8 m. The friction force of 15 N points left, opposite to the displacement, so the angle between them is 180 degrees and the work of friction is negative, −120 J.
območje: 0; -1,8 .. 10; 2,4
enota: 30
črta: 0; 0 -> 10; 0 | siva
pravokotnik: 4,2; 0 .. 6,2; 1,2 | siva
napis: 5,2; 0,6 | case | sredina
puščica: 4,2; 0,08 -> 1,4; 0,08 | F_{fr} = 15 N | nad | rdeča debelo
puščica: 4,2; -0,8 -> 9,2; -0,8 | displacement s = 8 m | pod | modra
napis: 5; 1,9 | F_{fr} and s opposite: α = 180° | sredina
:::

Friction points left, the case moves right. Over a distance of $8\,\text{m}$ a friction force of $15\,\text{N}$ does work $A = -15\,\text{N} \cdot 8\,\text{m} = -120\,\text{J}$: it slows down the motion of the case (it takes energy away from the case, more on this in the next topic).

**4. Several forces.** When several forces act on a body, we calculate the work of each one separately. The total work is the sum of these amounts of work, with their signs. Over a distance of $8\,\text{m}$ Ana pulls the case at an angle of $60^\circ$ (second picture): her force does $+200\,\text{J}$, friction $-120\,\text{J}$. The total work is $200\,\text{J} - 120\,\text{J} = 80\,\text{J}$.

:::premisli
We give a block a push so that it slides along a table, and then it stops because of friction. What sign does the work of the friction force have? Why?
---
Negative. Friction points opposite to the direction of motion, so it slows the motion down: $A = -F_\mathrm{fr}\,s$.
:::

**5. Power.** Let us return to Miha and Ana. Both did $300\,\text{J}$, Miha in $2\,\text{s}$, Ana in $4\,\text{s}$. Every second Miha did $150\,\text{J}$, Ana only $75\,\text{J}$. **Power** $P$ tells us how much work is done per unit of time:

$$P = \frac{A}{t}$$

The unit of power is the **watt**: $1\,\text{W} = 1\,\text{J/s}$. We often use $1\,\text{kW} = 1000\,\text{W}$. Watt's horsepower is about $746\,\text{W}$. In Slovenia we use the metric horsepower (symbol KM): $1\,\text{hp} \approx 736\,\text{W}$.

:::risba graf
opis: Work done against time for two technicians. Miha (dashed line) reaches 300 J in 2 s, then the work stays at 300 J. Ana (solid line) reaches 300 J in {t} s. A steeper line means greater power.
x: 0 .. 5,5 | 1 | t [s]
y: 0 .. 350 | 50 | A [J]
drsnik: t | 1 .. 5 | 0,5 | 4 | Ana's lifting time in seconds
črta: 0; 0 -> 2; 300 -> 5; 300 | modra črtkano
črta: 0; 0 -> t; 300 -> 5; 300 | oranžna debelo
napis: 2; 300 | Miha | nad
točka: t; 300 | Ana | pod desno
podnapis: Miha (dashed): 300 J in 2 s, power 150 W. Ana (solid): 300 J in {t} s, power {300/t:.0} W
:::

Both lines end at the same height, $300\,\text{J}$: the work is the same. They differ in steepness. The steepness is the work divided by the time, that is, the power. In the app, move Ana's time to $2\,\text{s}$, then to $1\,\text{s}$. Notice: at $2\,\text{s}$ the lines coincide (equal power), at $1\,\text{s}$ Ana's line is steeper and her power is $300\,\text{W}$.

In the simulation below (Work and power), set the mass to $60\,\text{kg}$ and the height to $10\,\text{m}$, then the time first to $20\,\text{s}$ and then to $10\,\text{s}$. The simulation writes the work as $A = m g h$: $m g$ is the weight and $h$ the distance. Watch: the work stays at $5886\,\text{J}$ (the simulation uses $g = 9.81\,\text{m/s}^2$), while the power doubles (from $294\,\text{W}$ to $589\,\text{W}$).

**6. Power and velocity.** Because $A = F s$ and $v = s/t$, we have

$$P = F \cdot v$$

This holds for a force in the direction of the velocity. A test with Miha's loudspeaker: $1.5\,\text{m}$ in $2\,\text{s}$ is $v = 0.75\,\text{m/s}$, so $P = 200\,\text{N} \cdot 0.75\,\text{m/s} = 150\,\text{W}$, the same as in point 5. At a constant velocity this is the power throughout the motion. If the velocity changes (a car accelerates), $F v$ gives the power at that moment, the **instantaneous power**.

**7. Work from power.** From $P = A/t$ it follows that $A = P \cdot t$. That is why we also measure electrical work in kilowatt-hours: $1\,\text{kWh} = 1000\,\text{W} \cdot 3600\,\text{s} = 3\,600\,000\,\text{J}$.

## Rešeni primeri

### Example 1: a case with drums (easier)

A drummer pushes a case with drums along a corridor with a constant horizontal force of $80\,\text{N}$ for $12\,\text{m}$. How much work does the drummer do?

**Podatki:** $F = 80\,\text{N}$ (horizontal, in the direction of motion), $s = 12\,\text{m}$
**Iščemo:** the work $A$

:::formula
$A = F \cdot s$ (force in the direction of motion, $\alpha = 0^\circ$)
:::

**Rešitev:**

1. The force points in the direction of motion, so $\alpha = 0^\circ$ and $A = F s$ holds.
2. Substitute: $A = 80\,\text{N} \cdot 12\,\text{m} = 960\,\text{J}$.
3. Does it make sense? The force drives the motion, so the work is positive.

**Odgovor:** the drummer does $960\,\text{J}$ of work.

### Example 2: a case with a mixing desk

Ana pulls a case along a horizontal floor with a force of $50\,\text{N}$ inclined at $60^\circ$ to the horizontal. The case moves by $8.0\,\text{m}$. How much work does her force do?

**Podatki:** $F = 50\,\text{N}$, $\alpha = 60^\circ$ (the angle between the force and the horizontal, which is also the direction of motion), $s = 8.0\,\text{m}$
**Iščemo:** the work of Ana's force $A$

:::formula
$A = F \cdot s \cdot \cos\alpha$
:::

**Rešitev:**

1. The force does not point in the direction of motion, so we use $A = F s \cos\alpha$.
2. The angle between the force and the displacement is $60^\circ$, so $\cos 60^\circ = 0.5$.
3. Substitute: $A = 50\,\text{N} \cdot 8.0\,\text{m} \cdot 0.5 = 200\,\text{J}$.
4. Does it make sense? If she pulled horizontally, she would do $400\,\text{J}$. Part of the force pulls upwards and does not move the case forwards, so the work is smaller (second picture in the Explanation).

**Odgovor:** Ana's force does $200\,\text{J}$ of work.

### Example 3: a concert grand on a stage lift (harder)

A Steinway D concert grand piano has a mass of about $480\,\text{kg}$. A stage lift raises it steadily from the storeroom by $1.5\,\text{m}$ in $20\,\text{s}$. How much power does the lift use just to raise the piano (neglect the mass of the platform and losses)? How much is this in horsepower? Use $g = 9.81\,\text{m/s}^2$ and $1\,\text{hp} = 735.5\,\text{W}$.

**Podatki:** $m = 480\,\text{kg}$, $s = 1.5\,\text{m}$, $t = 20\,\text{s}$, $g = 9.81\,\text{m/s}^2$, $1\,\text{hp} = 735.5\,\text{W}$, the lifting is steady
**Iščemo:** the power $P$ in watts and in horsepower

:::formula
In steady lifting $F = m g$; work $A = F \cdot s$, power $P = \dfrac{A}{t}$
:::

**Rešitev:**

1. **Force.** The piano moves uniformly, so the resultant is zero and the force of the lift equals the weight: $F = m g = 480\,\text{kg} \cdot 9.81\,\text{m/s}^2 = 4708.8\,\text{N} \approx 4710\,\text{N}$. The mass is known only approximately, to two significant figures, so we round the intermediate results to three figures and the answer to two.
2. **Work.** The force and the displacement both point upwards: $A = F s = 4708.8\,\text{N} \cdot 1.5\,\text{m} \approx 7060\,\text{J}$ (in the calculator, use the unrounded force). This is how much energy the piano gains in being lifted (more precisely, the piano–Earth system); in the next topic you will write it as $m g h$.
3. **Power.** Divide the work by the time: $P \approx 7060\,\text{J} / 20\,\text{s} \approx 353\,\text{W} \approx 350\,\text{W}$.
4. **In horsepower.** $353\,\text{W} / 735.5\,\text{W} \approx 0.48$, so almost half a horsepower.
5. **Check with $P = F v$.** The velocity is $v = 1.5\,\text{m} / 20\,\text{s} = 0.075\,\text{m/s}$, so $P \approx 4710\,\text{N} \cdot 0.075\,\text{m/s} \approx 353\,\text{W}$. ✓

**Odgovor:** to raise the piano, the lift uses about $350\,\text{W}$, which is almost half a horsepower. Watt would say: the power of half a horse.

### Example 4: your turn (the reverse problem)

A winch with a power of $300\,\text{W}$ steadily lifts a lighting rig with a mass of $120\,\text{kg}$ by $6.0\,\text{m}$. At what velocity does it lift the rig and how long does the lift take? Take $g = 10\,\text{m/s}^2$.

**Podatki:** $P = 300\,\text{W}$, $m = 120\,\text{kg}$, $s = 6.0\,\text{m}$, $g = 10\,\text{m/s}^2$, the lifting is steady
**Iščemo:** the velocity $v$ and the time $t$

:::formula
At a constant velocity $F = m g$; $P = F \cdot v$, so $v = \dfrac{P}{F}$; $t = \dfrac{s}{v}$
:::

**Rešitev:**

1. The velocity is constant, so the resultant is zero and the force of the winch equals the weight: $F = 120\,\text{kg} \cdot 10\,\text{m/s}^2 = 1200\,\text{N}$.
2. Rearrange $P = F v$, because we know the power and the force and are looking for the velocity: $v = P/F$.
3. Calculate $v$ yourself and then the time $t = s/v$ (the velocity is constant, so we simply divide the distance by the velocity). Check:

:::premisli
What are $v$ and $t$?
---
$v = 300\,\text{W} / 1200\,\text{N} = 0.25\,\text{m/s}$ and $t = 6.0\,\text{m} / 0.25\,\text{m/s} = 24\,\text{s}$. Check: $A = F s = 1200\,\text{N} \cdot 6.0\,\text{m} = 7200\,\text{J}$ and $P t = 300\,\text{W} \cdot 24\,\text{s} = 7200\,\text{J}$.
:::

## Pogoste napake

- **Mass instead of force.** “The work is $20\,\text{kg} \cdot 1.5\,\text{m} = 30$.” A kilogram is not a force. In lifting, substitute the weight $F = m g$; the result is in joules.
- **Force without distance.** “I held a loudspeaker, so I did work.” Tiredness is not work: without displacement $s = 0$ and $A = 0$.
- **Wrong angle.** The angle $\alpha$ is the angle between the force and the direction of the *displacement*, not the angle between the force and the vertical, and not the angle of a slope. Draw a sketch first. The calculator should be in degrees, otherwise you get e.g. $\cos 40 \approx -0.67$.
- **Forgotten sign.** “A friction force of $20\,\text{N}$ over a distance of $5\,\text{m}$ does $100\,\text{J}$.” Friction and air resistance point opposite to the displacement, so they do negative work: $-100\,\text{J}$.
- **Confusing work and power.** “Whoever is faster does more work” is wrong: for the same work, whoever is faster has greater power. Be careful when rearranging the formula too: $P = A/t$, not $P = A \cdot t$.

## Povzetek

- Work of a constant force in the direction of motion: $A = F s$; at an angle: $A = F s \cos\alpha$. Unit $1\,\text{J} = 1\,\text{N}\,\text{m}$.
- Work is the area under the graph of force against distance.
- A force perpendicular to the motion does no work; a force that opposes the motion does negative work. Without displacement there is no work.
- Power is work per unit of time: $P = A/t$, unit $1\,\text{W} = 1\,\text{J/s}$; $1\,\text{hp} \approx 736\,\text{W}$.
- At a constant velocity and with the force in the direction of motion: $P = F v$. From power we get work: $A = P t$.

## Drugače: Z analogijo

Work is like the amount of water you pour into a barrel. Power is like the flow rate of the tap: how many litres per second. You can fill the same barrel with a strong jet in half a minute or with a thin one in five minutes. In the end the amount of water is the same, but the flow rate was different. In the same way, Miha and Ana “poured” the same amount of work, $300\,\text{J}$, but Miha with twice the “flow rate”, $150\,\text{J}$ every second.

Think of the cosine as a shadow. Shine a light on the force from above, perpendicular to the floor. The shadow of the arrow on the floor is the part of the force that pulls in the direction of motion. A vertical force has no shadow on the floor, so it does no work.

## Drugače: Bolj natančno

**Why the cosine?** We resolve the force $\vec F$ into a component along the displacement $F_\parallel = F\cos\alpha$ and a component perpendicular to it $F_\perp = F\sin\alpha$. There is no displacement in the direction of $F_\perp$, so this component does no work. The work is therefore $A = F_\parallel s = F s\cos\alpha$. Mathematically this is the dot product of force and displacement, $A = \vec F \cdot \vec s$ (you will meet it later in mathematics).

**From the definition to $P = Fv$.** Substitute $A = F s$ into $P = A/t$:

$$P = \frac{F s}{t} = F \cdot \frac{s}{t} = F v$$

where $v = s/t$ is the velocity of the uniform motion.

**A variable force.** If the force along the path is not constant, the work is the area under the graph $F_\parallel(s)$, which is no longer a rectangle. For a force that increases uniformly from $0$ to $F_0$ over the distance $s$, this is a triangle, so $A = \tfrac{1}{2} F_0 s$.

**Average and instantaneous power.** $P = A/t$ is the average power in the time $t$. If the power changes, we get the instantaneous power by taking a very short time.

## Preveri se

? Three of the four forces do no work at all. Which force **does** do work?
- The force of the stage floor supporting a piano while technicians push it across the stage.
~ The floor supports the piano vertically upwards, the displacement is horizontal: $\alpha = 90^\circ$, so the work is zero.
- The weight of a guitar that a guitarist carries horizontally across the stage.
~ The weight points vertically downwards, the displacement is horizontal: $\alpha = 90^\circ$, $\cos 90^\circ = 0$, so the work is zero.
- The force of a technician pushing a piano that does not move.
~ The force may be large, but without displacement there is no work.
+ The force of a technician lifting a microphone stand onto the stage.
> Only in lifting the stand are the force and the displacement in the same direction ($\alpha = 0^\circ$), so $A = F s > 0$. In the other three there is either no displacement or the force is perpendicular to it.

? A technician pushes a case of cables $5\,\text{m}$ across the stage. The friction force on the case is $20\,\text{N}$. How much work does the friction force do?
= -100 J | 1
~ 100 | You forgot the sign. Friction points opposite to the displacement, so the work is negative.
~ 0 | Friction is not perpendicular to the displacement but opposes it, so it does do work.
> The friction force points opposite to the displacement: $A = -F_\mathrm{fr}\,s = -20\,\text{N} \cdot 5\,\text{m} = -100\,\text{J}$.

? A technician pushes a case horizontally with a force of $70\,\text{N}$ for $6\,\text{m}$. The friction on the case is $25\,\text{N}$. What is the total work of the two forces?
= 270 J | 1
~ 570 | You added the work of friction. Friction points opposite to the displacement, so its work is negative: $-150\,\text{J}$.
~ 420 | This is only the work of the technician's force. The total work is the sum of the work of all the forces.
~ -150 | This is only the work of friction.
> Technician: $70\,\text{N} \cdot 6\,\text{m} = 420\,\text{J}$. Friction: $-25\,\text{N} \cdot 6\,\text{m} = -150\,\text{J}$. In total $420\,\text{J} - 150\,\text{J} = 270\,\text{J}$.

? A technician pulls a case with a force of $60\,\text{N}$ at an angle of $40^\circ$ to the horizontal floor. The case moves by $10\,\text{m}$. How much work does the technician's force do? (To the nearest whole number.)
= 460 J | 2
~ 600 | That would be true for a horizontal force. You forgot $\cos 40^\circ$.
~ 386 | You used $\sin 40^\circ$. The direction of motion is horizontal, so what counts is $F\cos\alpha$.
~ -400 | The calculator was in radians. Switch to degrees: $\cos 40^\circ \approx 0.77$.
> $A = F s \cos\alpha = 60\,\text{N} \cdot 10\,\text{m} \cdot \cos 40^\circ \approx 460\,\text{J}$.

? A technician lifts a loudspeaker onto the stage once in $4\,\text{s}$, and an identical loudspeaker onto the same stage a second time in $2\,\text{s}$. What is true for the second lift?
+ The work stays the same, the power doubles.
- The work and the power both double.
~ The force and the distance are the same, so the work is the same. Time affects only the power.
- The work stays the same, the power halves.
~ For a shorter time $P = A/t$ is larger, not smaller.
- The work doubles, the power stays the same.
~ Being faster does not mean doing more work. Work depends on the force and the distance, not on the time.
> $A = F s$ does not depend on the time. For half the time, $P = A/t$ is twice as large.

? Maja calculates the power that a stage lift uses to raise a piano: the lift steadily raises a piano with a mass of $500\,\text{kg}$ by $1.5\,\text{m}$ in $30\,\text{s}$ ($g = 10\,\text{m/s}^2$). Her calculation: step 1 $F = m g = 5000\,\text{N}$; step 2 $A = F s = 7500\,\text{J}$; step 3 $P = A \cdot t = 225\,000\,\text{W}$. Which step is wrong?
- step 1
~ In steady lifting the force equals the weight $m g$, not the mass. $5000\,\text{N}$ is correct.
- step 2
~ The force and the displacement both point vertically upwards, $\alpha = 0^\circ$, so $A = F s$ is correct.
+ step 3
- None, everything is correct.
~ $225\,\text{kW}$ is absurdly large for a stage lift. Check the formula: power is work divided by time.
> The power is $P = A/t = 7500\,\text{J} / 30\,\text{s} = 250\,\text{W}$. The product of power and time is work, not power.

? The graph shows how the work of two winches increases with time while they lift the same load. Read the power of winch K from the graph.
:::risba graf
opis: A graph of work against time for two winches. The solid line K goes from the origin to the point 4 s and 6000 J. The dashed line L goes from the origin to the point 8 s and 6000 J.
x: 0 .. 9 | 1 | t [s]
y: 0 .. 7000 | 1000 | A [J]
črta: 0; 0 -> 4; 6000 | modra debelo
črta: 0; 0 -> 8; 6000 | oranžna črtkano
točka: 4; 6000 | K | nad
točka: 8; 6000 | L | nad
:::
= 1500 W | 10
~ 6000 | This is the work, not the power. You have to divide the work by the time.
~ 750 | This is the power of winch L. Winch K reaches $6000\,\text{J}$ in only $4\,\text{s}$.
~ 24000 | You multiplied the work by the time. Power is $A/t$.
> Winch K does $6000\,\text{J}$ in $4\,\text{s}$: $P = 6000\,\text{J} / 4\,\text{s} = 1500\,\text{W}$. A steeper line means greater power.

? A winch with a power of $1.2\,\text{kW}$ steadily lifts a rack of sound equipment with a mass of $300\,\text{kg}$. At what velocity does it lift the rack? Take $g = 10\,\text{m/s}^2$.
= 0.4 m/s | 0.01
~ 4 | You divided the power by the mass. You have to divide by the force, which equals the weight $m g = 3000\,\text{N}$.
~ 2.5 | You turned the formula upside down: $v = P/F$, not $F/P$.
~ 0.0004 | You did not convert kilowatts to watts: $1.2\,\text{kW} = 1200\,\text{W}$.
> At a constant velocity $F = m g = 3000\,\text{N}$. From $P = F v$ it follows that $v = P/F = 1200\,\text{W} / 3000\,\text{N} = 0.4\,\text{m/s}$.

? Put in order the steps for solving a problem in which you are looking for the power of a force that pulls a body at an angle.
1. Draw a sketch with the force and the direction of the displacement.
2. From the sketch determine the angle $\alpha$ between the force and the displacement.
3. Calculate the work $A = F s \cos\alpha$.
4. Divide the work by the time in seconds: $P = A/t$.
5. Check the sign and the unit of the result (W).
> Without a sketch you do not know the angle, without the angle no work, without the work no power. At the end you check whether the result makes sense.

<<RACUN
vrednost: 200*1.5 | 300
vrednost: 300/2 | 150
vrednost: 300/4 | 75
vrednost: 50*8*cos(60°) | 200
vrednost: 80*12 | 960
vrednost: 480*9.81 | 4708.8
vrednost: 4708.8*1.5 | 7063.2
vrednost: 480*9.81*1.5/20 | 353.16
vrednost: 353/735.5 | 0.48
vrednost: 4708.8*0.075 | 353.16
vrednost: 200*0.75 | 150
vrednost: 70*6-25*6 | 270
vrednost: 300/1200 | 0.25
vrednost: 6/0.25 | 24
vrednost: -15*8 | -120
vrednost: 200-120 | 80
vrednost: -20*5 | -100
vrednost: 1200/(300*10) | 0.4
vrednost: 1200*0.25 | 300
vrednost: 300*24 | 7200
vrednost: 600*cos(40*pi/180) | 459.63
vrednost: 6000/4 | 1500
vrednost: 7500/30 | 250
enote: 1*kW*h | 3600000*J
>>

:::simboli
A | work | A = F \cdot s \cdot \cos\alpha | J | force in the direction of motion: $A = F s$
F | force | | N | in steady lifting $F = m g$
s | distance (displacement) | | m
\alpha | angle between the force and the direction of the displacement | | ^\circ
P | power | P = \frac{A}{t} | W | at a constant velocity $P = F v$
t | time | | s
v | velocity | v = \frac{s}{t} | m/s
m | mass | | kg
g | gravitational acceleration | | m/s^2 | $9.81$ or approximately $10\,\mathrm{m/s^2}$
F_\parallel | component of the force in the direction of the displacement | F_\parallel = F\cos\alpha | N
F_\perp | component of the force perpendicular to the displacement | F_\perp = F\sin\alpha | N
F_\mathrm{fr} | friction force | | N
F_0 | final force for a uniformly increasing force | | N
:::
