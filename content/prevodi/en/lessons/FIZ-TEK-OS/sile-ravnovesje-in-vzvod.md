---
izvirnik: 51dfb8322460
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

During the break Žan extends his selfie stick all the way and announces: “The phone always weighs $1.6\,\mathrm{N}$, so the stick is equally hard to hold no matter how long it is.” Check him yourself. Hang a bunch of keys on the end of a wooden spoon and hold it horizontally, first very close to the keys, then by the other end. The difference is obvious.

The weight of the phone really does not change. What changes is how strongly the phone turns the stick about your hand. In competitions this idea appears in three forms: several forces act on an object at once, an object can turn about an axis (a lever), or we raise a load with a rope over pulleys. You solve all three with the same question: what must be true for the object to be at rest?

## Razlaga

**1. Several forces on the same object.** We draw a force as an arrow: the length shows the magnitude, the tip the direction. Several forces on the same object can be replaced by a single force with the same effect. We call it the **resultant** $F_R$.

Two robots in a warehouse are pulling the same box, the first with a force of $3\,\mathrm{N}$, the second with $4\,\mathrm{N}$. We change the angle between the forces:

| angle between the forces | resultant |
|---|---|
| $0^\circ$ (same direction) | $7\,\mathrm{N}$ |
| $90^\circ$ | $5\,\mathrm{N}$ |
| $180^\circ$ (opposite directions) | $1\,\mathrm{N}$ |

The larger the angle between the forces, the smaller the resultant. It always lies between the difference and the sum of the two forces. We add forces in the same direction:

$$F_R = F_1 + F_2$$

For opposite directions we subtract the smaller from the larger, and the resultant points in the direction of the larger. For any angle the **parallelogram rule** holds: we draw the arrows from the same point and complete them to a parallelogram. The resultant is its diagonal from this point.

:::risba skica
opis: The parallelogram rule with a right angle. From the same point, F₁ = 3 N points to the right and F₂ = 4 N upwards. Dashed lines complete the rectangle, and the diagonal from the starting point is the resultant 5 N.
območje: 0; 0 .. 6; 5
enota: 40
puščica: 1; 0,5 -> 4; 0,5 | F_1 = 3 N | pod | modra
puščica: 1; 0,5 -> 1; 4,5 | F_2 = 4 N | levo | modra
črta: 4; 0,5 -> 4; 4,5 | črtkano
črta: 1; 4,5 -> 4; 4,5 | črtkano
puščica: 1; 0,5 -> 4; 4,5 | F_R = 5 N | desno | oranžna
:::

With a right angle the parallelogram is a rectangle, and the diagonal is the hypotenuse of a right-angled triangle. So by Pythagoras' theorem:

$$F_R = \sqrt{F_1^2 + F_2^2}$$

:::premisli
Two strings pull with the same force $F$. We slowly increase the angle between them from $0^\circ$ to $180^\circ$. How does the resultant change? How large is it at $120^\circ$?
---
It decreases from $2F$ to zero. At $120^\circ$ the parallelogram is a rhombus, which the diagonal divides into two equilateral triangles. So the diagonal is as long as a side: the resultant is $F$, as large as each force on its own.
:::

**2. Equilibrium of forces.** An object is at rest when the resultant of all the forces on it is zero. The weight pulls a phone on a table downwards, and the table pushes it upwards just as strongly. If you know all the forces except one, the missing force is as large as the resultant of the others and points in the opposite direction.

**3. The lever.** A **lever** is a rigid object that can turn about an axis. We place a ruler across a pencil at its middle and put phones, power banks and coins on it. We write down the forces and the distances from the axis, on the left ($F_1$, $r_1$) and on the right ($F_2$, $r_2$), at which the ruler comes to rest horizontally:

| $F_1$ [N] | $r_1$ [cm] | $F_2$ [N] | $r_2$ [cm] |
|---|---|---|---|
| $2$ | $10$ | $1$ | $20$ |
| $2$ | $15$ | $3$ | $10$ |
| $4$ | $5$ | $1$ | $20$ |
| $3$ | $12$ | $2$ | $18$ |

Multiply the force by the distance on each side. In the rows you get $20 = 20$, $30 = 30$, $20 = 20$ and $36 = 36$ (in $\mathrm{N\,cm}$). A small force far from the axis can do as much as a large one close to it.

The distance from the axis to the force is called the **lever arm** $r$. We measure it perpendicular to the direction of the force: if a force acts vertically on a horizontal ruler, the lever arm is simply the distance along the ruler. The product of the force and the lever arm is the **torque**:

$$M = F \cdot r$$

The unit of torque is the newton metre ($\mathrm{N\,m}$). **The lever rule**: a lever is in equilibrium when the torque turning it in one direction is equal to the torque turning it in the other. For one force on each side the condition (equation) is:

$$F_1 \cdot r_1 = F_2 \cdot r_2$$

If there are several forces on the same side, add up their torques. For an object at rest both conditions must hold: the torques balance and the resultant of the forces is zero. That is why the axis of the lever pushes with a force that balances all the others.

:::premisli
Žan extends the stick from $20\,\mathrm{cm}$ to $80\,\mathrm{cm}$. How many times larger is the torque of the phone about his hand now? What does this mean for Žan's claim?
---
Four times larger: the force is the same, but the lever arm is four times as long. Žan is not right. His hand has to balance four times the torque, so a long stick is much harder to hold horizontally.
:::

**4. Pulleys.** A **fixed pulley** is attached, for example, to the ceiling. It only redirects the rope: you pull downwards, the load goes up. The force is equal to the weight of the load $F_g$, so a fixed pulley is only for convenience.

A **movable pulley** hangs on the rope and rises together with the load. It is supported by two segments of rope, and each supports half:

:::risba skica
opis: A movable pulley. The wheel hangs on the rope. The left rope segment is attached to the ceiling, the right segment goes up to the hand, which pulls with the force F. The left segment also pulls with the force F. The load hangs below the pulley, and its weight points downwards.
območje: 0; 0 .. 6; 6
enota: 40
črta: 0,8; 5,5 -> 3; 5,5 | debelo
krog: 3; 3,4 | 0,8 | modra
črta: 2,2; 3,4 -> 2,2; 5,5
črta: 3,8; 3,4 -> 3,8; 4,6
puščica: 3,8; 4,6 -> 3,8; 5,8 | F | desno | oranžna
napis: 2,2; 4,4 | F | levo
črta: 3; 3,4 -> 3; 2
pravokotnik: 2,3; 1,2 .. 3,7; 2 | siva
puščica: 3; 1,2 -> 3; 0,2 | F_g | desno | rdeča
:::

$$F = \frac{F_g}{2}$$

You pay for the smaller force with a longer distance. When you raise the load by $1\,\mathrm{m}$, both rope segments must get shorter, each by $1\,\mathrm{m}$. So you pull $2\,\mathrm{m}$ of rope. What you gain in force, you lose in distance.

A **pulley system** consists of several pulleys. Count the rope segments that support the movable part and denote their number by $n$. If the movable pulley itself has a weight $F_s$, the same rope segments support it:

$$F = \frac{F_g + F_s}{n}$$

In doing so you pull $n$ times as much rope as the load rises.

In the simulation “Pulleys” below, set the mass of the load to $40\,\mathrm{kg}$ and switch between “fixed pulley”, “movable pulley” and “pulley system”. Notice how large the force needed is in each case and how it is related to the number of rope segments that support the load.

## Rešeni primeri

### Example 1 (easier): a parcel of phones

A parcel of new phones is lying on the smooth floor of a warehouse. The first robot pulls it with a force of $30\,\mathrm{N}$ to the east, the second with a force of $40\,\mathrm{N}$ to the north. What is the resultant? With what force and in which direction must a third robot pull for the parcel to stay at rest? We neglect friction.

**Podatki:** $F_1 = 30\,\mathrm{N}$ (east), $F_2 = 40\,\mathrm{N}$ (north), angle between the forces $90^\circ$, no friction
**Iščemo:** the resultant $F_R$ and the force of the third robot $F_3$

:::formula
$F_R = \sqrt{F_1^2 + F_2^2}$; for equilibrium $F_3 = F_R$, in the opposite direction
:::

**Rešitev:**

1. The forces are perpendicular, so we must not simply add them; we use Pythagoras' theorem.
2. $F_R = \sqrt{30^2 + 40^2}\,\mathrm{N} = \sqrt{2500}\,\mathrm{N} = 50\,\mathrm{N}$.
3. The parcel is at rest only if the resultant of all three forces is zero. So the third force must cancel $F_R$.
4. Answer: the resultant is $50\,\mathrm{N}$ and points between east and north, closer to north. The third robot must pull with a force of $50\,\mathrm{N}$ in the opposite direction, between south and west.

### Example 2: a selfie stick

Žan is holding a light selfie stick horizontally. His index finger is under the stick and is the axis of rotation. His little finger is $8\,\mathrm{cm}$ behind the index finger and presses the stick downwards. The phone, with a weight of $1.6\,\mathrm{N}$, is $80\,\mathrm{cm}$ in front of the index finger. With what force does the little finger press, and with what force does the index finger support the stick? We neglect the weight of the stick.

**Podatki:** $F_1 = 1.6\,\mathrm{N}$, $r_1 = 80\,\mathrm{cm} = 0.8\,\mathrm{m}$, $r_2 = 8\,\mathrm{cm} = 0.08\,\mathrm{m}$, the stick is light
**Iščemo:** the force of the little finger $F_2$ and the force of the support (index finger) $F_o$

:::formula
$F_1 \cdot r_1 = F_2 \cdot r_2$, then from the equilibrium of forces $F_o = F_1 + F_2$
:::

**Rešitev:**

1. The phone turns the stick so that its front end goes down. The little finger behind the axis must turn it back, so it presses downwards.
2. Torque of the phone: $M = 1.6\,\mathrm{N} \cdot 0.8\,\mathrm{m} = 1.28\,\mathrm{N\,m}$.
3. The little finger must provide the same torque: $F_2 = \dfrac{1.28\,\mathrm{N\,m}}{0.08\,\mathrm{m}} = 16\,\mathrm{N}$.
4. The forces of the phone and of the little finger point downwards, and that of the index finger upwards. For equilibrium of forces: $F_o = 1.6\,\mathrm{N} + 16\,\mathrm{N} = 17.6\,\mathrm{N}$.
5. Answer: the little finger presses with a force of $16\,\mathrm{N}$, and the index finger supports with a force of $17.6\,\mathrm{N}$. With a stick only $20\,\mathrm{cm}$ long, the little finger would press with $4\,\mathrm{N}$, so four times less.

### Example 3 (harder): an antenna on a mast

A technician stands next to a mobile phone mast and raises an antenna with a weight of $360\,\mathrm{N}$. At the top of the mast there is a fixed pulley, and the antenna hangs on a movable pulley with a weight of $40\,\mathrm{N}$. The movable pulley is supported by two rope segments, and the free end of the rope goes over the fixed pulley to the technician, who pulls downwards.

a) With what force does he pull?
b) How much rope does he pull to raise the antenna by $4\,\mathrm{m}$?
c) The technician can pull with a force of at most $450\,\mathrm{N}$. What is the greatest weight of an antenna that he can still raise?

**Podatki:** $F_g = 360\,\mathrm{N}$, $F_s = 40\,\mathrm{N}$, $n = 2$, $h = 4\,\mathrm{m}$, maximum force $450\,\mathrm{N}$
**Iščemo:** the force $F$, the length of rope pulled $s_v$, the greatest weight of the antenna

:::formula
$F = \dfrac{F_g + F_s}{n}$ and $s_v = n \cdot h$
:::

**Rešitev:**

1. The fixed pulley only redirects the rope, it does not reduce the force. What counts is the movable pulley with its two supporting rope segments.
2. a) The rope segments support the antenna and the pulley: $F = \dfrac{360\,\mathrm{N} + 40\,\mathrm{N}}{2} = 200\,\mathrm{N}$.
3. b) Each segment gets shorter by $4\,\mathrm{m}$: $s_v = 2 \cdot 4\,\mathrm{m} = 8\,\mathrm{m}$.
4. c) Turn the problem round: at the maximum force the two rope segments together support $2 \cdot 450\,\mathrm{N}$. How much of this is left for the antenna? Calculate it yourself.

:::premisli
What is the greatest weight of the antenna?
---
Together the rope segments support $2 \cdot 450\,\mathrm{N} = 900\,\mathrm{N}$. Of this, $40\,\mathrm{N}$ goes to the movable pulley, and $900\,\mathrm{N} - 40\,\mathrm{N} = 860\,\mathrm{N}$ is left for the antenna. Anyone who forgets the pulley gets the wrong answer, $900\,\mathrm{N}$.
:::

## Pogoste napake

- **You add forces like numbers.** “$30\,\mathrm{N}$ and $40\,\mathrm{N}$ make $70\,\mathrm{N}$.” This is true only if they point in the same direction. At a right angle the resultant is $50\,\mathrm{N}$, in opposite directions $10\,\mathrm{N}$. Check the angle first.
- **“Each of two strings supports half.”** This is true only if the strings hang vertically. The further apart they are spread, the larger the force in each one. At an angle of $120^\circ$ between them, each supports the whole weight.
- **The lever arm from the end of the stick.** You measure the lever arm from the axis, not from the edge of the object, and perpendicular to the direction of the force. For the selfie stick this is the distance from the index finger, not from the end of the handle.
- **“A pulley saves work.”** A movable pulley halves the force, but you pull twice as much rope. A fixed pulley does not reduce the force at all, it only redirects it.
- **A forgotten force.** The weight of the movable pulley or the force in the support of a lever. Before calculating, list all the forces on the object.

## Povzetek

- The resultant replaces several forces. Same direction: sum; opposite directions: difference; right angle: $F_R = \sqrt{F_1^2 + F_2^2}$; in general the parallelogram rule.
- Two equal forces at an angle of $120^\circ$ have a resultant equal to each of them.
- An object is at rest when the resultant of all the forces is zero and the torques balance.
- Torque $M = F \cdot r$; the lever arm $r$ is measured from the axis, perpendicular to the force. Lever: $F_1 \cdot r_1 = F_2 \cdot r_2$.
- A fixed pulley only redirects the force. A movable one halves it, but doubles the length of rope pulled.
- A pulley system with $n$ supporting rope segments: $F = \dfrac{F_g + F_s}{n}$, and you pull $n$ times as much rope.

## Drugače: Korak za korakom s številkami

On a ruler supported in the middle there are, on the left, a phone $2\,\mathrm{N}$ at a distance of $12\,\mathrm{cm}$ and a power bank $3\,\mathrm{N}$ at a distance of $4\,\mathrm{cm}$. What load must you place on the right, $8\,\mathrm{cm}$ from the axis?

1. Choose the axis: the pencil under the middle of the ruler.
2. Torques on the left: $2 \cdot 12 = 24$ and $3 \cdot 4 = 12$, altogether $36\,\mathrm{N\,cm}$.
3. The torque on the right must be the same: $F \cdot 8\,\mathrm{cm} = 36\,\mathrm{N\,cm}$.
4. Divide by the lever arm: $F = 36 : 8 = 4.5\,\mathrm{N}$.
5. Also check the equilibrium of forces: the pencil pushes upwards with $2 + 3 + 4.5 = 9.5\,\mathrm{N}$.

With a lever you can stay in centimetres, since both sides have the same unit. But for a torque in $\mathrm{N\,m}$, convert the centimetres to metres.

## Drugače: Kot zgodba

At a concert Žan held up his selfie stick, extended to $80\,\mathrm{cm}$. After three songs his wrist hurt as if he were holding a litre of milk. And yet the phone was lighter than an apple.

Nika shortened the stick to $20\,\mathrm{cm}$ for him. “The phone is the same,” she said, “but the lever arm is four times shorter. Before, your fingers were loaded by four times the torque.” Žan did the sums: before, his little finger had pressed with $16\,\mathrm{N}$, now with only $4\,\mathrm{N}$. His index finger felt the difference too: before it had supported $17.6\,\mathrm{N}$, now $5.6\,\mathrm{N}$.

On his way home Žan noticed a technician on a mast. With pulleys and without effort, he was raising an antenna that was heavier than himself. “He pays for something too,” thought Žan. “For a smaller force he pulls more rope.”

## Preveri se

? Which statement about pulleys is correct?
- A fixed pulley halves the force needed.
~ A fixed pulley only changes the direction of the force. You have to pull with a force equal to the weight of the load.
+ A movable pulley halves the force needed, but you pull twice as much rope.
- With a movable pulley you save half of the work.
~ The force is half as large, but the distance is twice as long. The product of force and distance, the work, stays the same.
- A pulley system with four supporting rope segments reduces the force by $4\,\mathrm{N}$.
~ The force is divided by the number of supporting rope segments: it becomes four times smaller, not $4\,\mathrm{N}$ smaller.
> A movable pulley is supported by two rope segments, so $F = \dfrac{F_g}{2}$; each segment gets shorter by the height of the lift, so you pull twice that length.

? Two forces of $10\,\mathrm{N}$ each act on the same object at different angles. Put the cases in order from the smallest to the largest resultant.
1. angle between the forces $180^\circ$
2. angle between the forces $120^\circ$
3. angle between the forces $90^\circ$
4. angle between the forces $0^\circ$
> The resultants are $0\,\mathrm{N}$, $10\,\mathrm{N}$, about $14\,\mathrm{N}$ ($\sqrt{10^2 + 10^2}$) and $20\,\mathrm{N}$. A larger angle means a smaller resultant.

? A rod is supported in the middle. Read the forces and lever arms from the drawing and calculate with what force $F$ you must press on the right for the rod to be in equilibrium. Neglect the weight of the rod.
:::risba skica
opis: A horizontal rod is supported in the middle. To the left of the support, 2 N hangs at a distance of 30 cm and 4 N at a distance of 10 cm. To the right of the support, at a distance of 25 cm, an unknown force F acts downwards.
območje: -4; -3 .. 4; 2
enota: 36
črta: -3,5; 0 -> 3,5; 0 | debelo
lik: 0; 0 -> -0,4; -0,7 -> 0,4; -0,7 | siva
puščica: -3; 0 -> -3; -1,6 | 2 N | levo | modra
puščica: -1; 0 -> -1; -2,4 | 4 N | levo | modra
puščica: 2,5; 0 -> 2,5; -2 | F | desno | oranžna
črta: -3; 1,2 -> 0; 1,2 | črtkano
napis: -1,5; 1,2 | 30 cm | nad
črta: -1; 0,5 -> 0; 0,5 | črtkano
napis: -0,5; 0,5 | 10 cm | nad
črta: 0; 0,5 -> 2,5; 0,5 | črtkano
napis: 1,25; 0,5 | 25 cm | nad
:::
= 4 N | 0.05
~ 6 | You added the forces without the lever arms. On a lever it is the torques that count: force times lever arm.
~ 2.4 | You took only $2\,\mathrm{N}$ at $30\,\mathrm{cm}$ into account. You must add the torque of the $4\,\mathrm{N}$ weight.
> Torques on the left: $2 \cdot 30 + 4 \cdot 10 = 100\,\mathrm{N\,cm}$. On the right: $F \cdot 25\,\mathrm{cm} = 100\,\mathrm{N\,cm}$, so $F = 4\,\mathrm{N}$.

? We raise a load with a weight of $600\,\mathrm{N}$ using a movable pulley with a weight of $40\,\mathrm{N}$, supported by two rope segments. A pupil wrote three steps. (A) There are two supporting rope segments. (B) $F = 600\,\mathrm{N} : 2 = 300\,\mathrm{N}$. (C) To raise it by $1\,\mathrm{m}$ we pull $2\,\mathrm{m}$ of rope. Where is the mistake?
- In step A, because there are three supporting segments.
~ One movable pulley hangs on two rope segments. Step A is correct.
+ In step B, because he forgot the weight of the pulley; the correct value is $320\,\mathrm{N}$.
- In step C, because we pull only $1\,\mathrm{m}$ of rope.
~ Each of the two segments gets shorter by $1\,\mathrm{m}$, so we pull $2\,\mathrm{m}$. Step C is correct.
- There is no mistake.
~ The movable pulley rises together with the load, so the rope segments support its weight too.
> $F = \dfrac{600\,\mathrm{N} + 40\,\mathrm{N}}{2} = 320\,\mathrm{N}$.

? An advertising screen in a phone shop has a weight of $50\,\mathrm{N}$. It hangs on two equally long strings that make an angle of $120^\circ$ with each other. What is the tension force in each string?
= 50 N | 0.5
~ 25 | Half of the weight would be right only if the strings hung vertically. At an angle, part of the force of each string is used for pulling sideways.
~ 100 | The resultant of the two strings must be equal to the weight, not to twice the weight.
> The resultant of the forces of the strings must be $50\,\mathrm{N}$ upwards. Two equal forces at an angle of $120^\circ$ have a resultant equal to each of them, so the tension force in each string is $50\,\mathrm{N}$.

:::simboli
F_R | resultant | | N | the force that replaces all the forces
F_1, F_2 | first and second force | | N
F_3 | force of the third robot | | N
M | torque | M = F \cdot r | N\,m
F | force; for a pulley, the force with which we pull the rope | | N
r | lever arm | | m | perpendicular distance from the axis to the line of action of the force
r_1, r_2 | lever arms of the first and the second force | | m
F_g | weight of the load | | N
F_s | weight of the movable pulley | | N
n | number of rope segments that support the movable part | | –
F_o | force of the support (index finger) | F_o = F_1 + F_2 | N
s_v | length of rope pulled | s_v = n \cdot h | m
h | height by which the load is raised | | m
:::

<<RACUN
vrednost: 3+4 | 7
vrednost: sqrt(3^2+4^2) | 5
vrednost: 4-3 | 1
vrednost: 3*12 | 36
vrednost: 2*18 | 36
vrednost: sqrt(30^2+40^2) | 50
vrednost: 1.6*0.8 | 1.28
vrednost: 1.28/0.08 | 16
vrednost: 1.6+16 | 17.6
vrednost: 1.6*0.2/0.08 | 4
vrednost: (360+40)/2 | 200
vrednost: 2*4 | 8
resi: (G+40)/2=450 | G | 860
vrednost: (2*30+4*10)/25 | 4
vrednost: (600+40)/2 | 320
vrednost: sqrt(10^2+10^2) | 14.14
vrednost: (2*12+3*4)/8 | 4.5
vrednost: 2+3+4.5 | 9.5
vrednost: 4+1.6 | 5.6
resi: 2*T*cos(60°)=50 | T | 50
>>
