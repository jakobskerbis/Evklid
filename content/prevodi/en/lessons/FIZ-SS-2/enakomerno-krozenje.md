---
izvirnik: 3c4fea690914
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On a Slovenian motorway a car may travel at up to $130\,\mathrm{km/h}$. The International Space Station (ISS) circles the whole Earth in $93$ minutes. Its orbit is almost exactly a circle with a radius of $6790\,\mathrm{km}$, measured from the centre of the Earth. So how fast does it fly?

A calculation that you will be able to do in a few minutes gives almost $7.7\,\mathrm{km}$ per second. That is more than $27\,000\,\mathrm{km/h}$, i.e. more than two hundred times faster than a car on a motorway.

The second question is even more interesting. Why does the station not fly straight off into space but stay on a circle? The answer lies in **centripetal acceleration**. With the same tools we describe the Moon around the Earth, the Earth around the Sun, television satellites and the centrifuge in which astronauts train.

## Razlaga

We will build up circular motion from small steps. After each there is a short question to check yourself, with the answer in brackets.

**1. What “uniform” means.** A body moves in a circle **uniformly** when it covers equally long arcs of the circle in any equal time intervals. The time for one complete revolution is the **period** $t_0$. The number of revolutions in one second is the **frequency** $\nu = \dfrac{1}{t_0}$, with the unit $\mathrm{s^{-1}}$; this unit is also called the hertz, $1\,\mathrm{s^{-1}} = 1\,\mathrm{Hz}$.

*Preveri:* a merry-go-round makes one revolution in $4\,\mathrm{s}$. What is the frequency? ($\nu = 0.25\,\mathrm{s^{-1}}$)

**2. Orbital speed.** In one revolution a body travels the circumference of the circle $2\pi r$ and takes the time $t_0$ to do so. The magnitude of the velocity is the distance divided by the time:

$$v = \frac{2\pi r}{t_0}$$

We call this the **orbital speed** (the speed along the circle). For the ISS $t_0 = 93\,\mathrm{min} = 5580\,\mathrm{s}$ and $r = 6.79 \cdot 10^6\,\mathrm{m}$, so $v \approx 7650\,\mathrm{m/s}$.

*Preveri:* two children sit on the same merry-go-round, so they have the same period. The first moves on a circle with twice the radius. Which one is faster? (The first, twice as fast: in the same time they travel twice the distance.)

**3. Direction of the velocity.** Velocity is a vector, so it also has a direction. At every point it points along the **tangent** to the circle, that is perpendicular to the radius. As the body moves along the circle, this direction keeps turning. The magnitude $v$ stays the same, but the vector $\vec v$ does not.

:::risba skica
opis: A circle with centre S and radius 2. A body moves around it clockwise. At four points (top, right, bottom and left) an equally long velocity arrow v is drawn. Each is perpendicular to the radius to its point, so they point in four different directions: to the right, down, to the left and up. At the top point the radius is drawn as a dashed line with a right-angle mark.
območje: -3,6; -2,8 .. 3,6; 2,8
krog: 0; 0 | 2 | siva
črta: 0; 0 -> 0; 2 | črtkano
pravikot: 0; 2 | 0; 0 | 1,4; 2
točka: 0; 0 | S | pod
puščica: 0; 2 -> 1,4; 2 | v | nad | modra
puščica: 2; 0 -> 2; -1,4 | v | desno | modra
puščica: 0; -2 -> -1,4; -2 | v | pod | modra
puščica: -2; 0 -> -2; 1,4 | v | levo | modra
podnapis: The velocity points along the tangent: its magnitude is the same everywhere, but its direction turns.
:::

:::premisli
You whirl a stone on a string in a horizontal plane. Just when the stone is north of your hand and moving towards the east, the string breaks. Where does the stone fly: to the north (outwards), to the east or on along the curve? Make a prediction, then check it in the simulation below.
---
To the east, along the tangent. When the string no longer pulls, no force acts on the stone in the horizontal direction. By Newton's first law it therefore continues in a straight line, in the direction of the velocity it had at that moment. Nothing pushes it outwards.
:::

**4. Acceleration without a change in magnitude.** Acceleration tells us how quickly the velocity vector changes, not just its magnitude. In circular motion the direction changes, so the body has an acceleration.

Where does it point? The body in the picture moves clockwise. At the top, at point $A$, the velocity $\vec v_1$ points horizontally to the right. A quarter of a revolution later, at point $B$, the equally long velocity $\vec v_2$ points vertically down.

:::risba skica
opis: On the left is a circle with centre S. At the top, at point A, the arrow v₁ points to the right. On the right side, at point B, the arrow v₂ points down. In the middle of the arc between A and B is the point M, from which a dashed arrow points towards S. On the right v₁ and v₂ are drawn from the same point O: v₁ to the right, v₂ down. The arrow Δv goes from the end of v₁ to the end of v₂, that is obliquely down and to the left, parallel to the dashed arrow at M.
območje: -5,6; -2,6 .. 5,6; 2,9
krog: -3; 0 | 2 | siva
točka: -3; 0 | S | pod
točka: -3; 2 | A | nad levo
točka: -1; 0 | B | levo
puščica: -3; 2 -> -1,6; 2 | v_1 | nad | modra
puščica: -1; 0 -> -1; -1,4 | v_2 | desno | modra
točka: -1,59; 1,41 | M | desno
puščica: -1,59; 1,41 -> -2,40; 0,60 | | | črtkano
točka: 2,2; 1,2 | O | levo
puščica: 2,2; 1,2 -> 4,6; 1,2 | v_1 | nad | modra
puščica: 2,2; 1,2 -> 2,2; -1,2 | v_2 | levo | modra
puščica: 4,6; 1,2 -> 2,2; -1,2 | Δv | desno | oranžna
podnapis: The change of velocity Δv points the same way as the dashed arrow at M: towards the centre.
:::

On the right both velocities are drawn from the same point $O$. The change of velocity $\Delta \vec v$ is the arrow from the end of $\vec v_1$ to the end of $\vec v_2$: it points down and to the left. In the middle of the arc $AB$, at point $M$, this is exactly the direction towards $S$. On any small piece of the circle we get the same: the change of velocity points from the middle of the arc towards the centre.

We call such an acceleration **centripetal** or **radial acceleration** $a_r$. The word “centripetal” means “seeking the centre”.

*Preveri:* where does the acceleration of the ISS point when it flies directly over Slovenia? (Towards the centre of the Earth, i.e. vertically down.)

**5. How large the acceleration is.** The magnitude of the centripetal acceleration is

$$a_r = \frac{v^2}{r}$$

Why the square of the speed? At a greater speed the vector $\vec v$ is longer, so the same turn means a larger change. In addition, at a greater speed the body covers the arc faster, so the direction turns faster. Each reason brings one factor of $v$. In numbers: at twice the speed $\Delta v$ for the same turn is twice as long and arises in half the time, so the acceleration is $2 \cdot 2 = 4$ times larger. A larger radius means a gentler curve: the direction turns more slowly, so $a_r$ is smaller. You will find an exact derivation with a picture of two similar triangles below in “Another way: More precisely”.

For the ISS this gives $a_r \approx 8.6\,\mathrm{m/s^2}$ (the calculation is in Example 2). This and other bodies are collected in the table.

| Body (period) | $r$ | $v$ | $a_r$ |
|---|---|---|---|
| ISS ($93\,\mathrm{min}$) | $6790\,\mathrm{km}$ | $7.65\,\mathrm{km/s}$ | $8.6\,\mathrm{m/s^2}$ |
| TV satellite ($\approx 24\,\mathrm{h}$) | $42\,200\,\mathrm{km}$ | $3.1\,\mathrm{km/s}$ | $0.22\,\mathrm{m/s^2}$ |
| Moon ($27.3$ days) | $384\,000\,\mathrm{km}$ | $1.0\,\mathrm{km/s}$ | $0.0027\,\mathrm{m/s^2}$ |
| Earth around the Sun ($365$ days) | $1.5 \cdot 10^{8}\,\mathrm{km}$ | $29.9\,\mathrm{km/s}$ | $0.0060\,\mathrm{m/s^2}$ |

The data in the table are rounded, so the last digit may differ slightly from the measured one.

*Preveri:* you double the speed, the radius stays the same. By what factor does $a_r$ increase? (Fourfold, because $v$ is squared.)

The graph shows the same thing. The horizontal axis shows the speed in $\mathrm{km/s}$, the vertical axis the acceleration. The solid (blue) curve with points is for an orbital radius of $6800\,\mathrm{km}$, as for the ISS. The dashed (grey) curve always shows the ISS, so at the start the curves overlap. The point at $8\,\mathrm{km/s}$ lies at $9.41\,\mathrm{m/s^2}$, the point at $4\,\mathrm{km/s}$ at $2.35\,\mathrm{m/s^2}$: four times lower. In the app, move the radius slider to $42\,000\,\mathrm{km}$ (the orbit of a TV satellite). Notice two things: the solid curve flattens far below the dashed one, and the values in the caption still differ by a factor of four (divide them).

:::risba graf
opis: Graph of centripetal acceleration against speed at a constant orbital radius. The solid blue curve is a parabola through the origin. The dashed grey parabola always shows the ISS with a radius of 6.8 thousand km for comparison; at the initial radius the curves overlap. In the app you change the radius for the blue curve with a slider; the chosen radius is {r} thousand km. At 4 km/s the acceleration is {16/r:.2} m/s², at 8 km/s {64/r:.2} m/s², i.e. four times as much.
x: 0 .. 10 | 2 | v [km/s]
y: 0 .. 16 | 4 | a_r [m/s^2]
drsnik: r | 6,4 .. 42 | 0,2 | 6,8 | orbital radius in thousands of km
f: x^2/r | modra
f: x^2/6,8 | siva črtkano
točka: 4; 16/r
točka: 8; 64/r
podnapis: Radius {r} thousand km: at 4 km/s aᵣ = {16/r:.2} m/s², at 8 km/s {64/r:.2} m/s².
:::

:::premisli
The Earth flies around the Sun almost four times faster than the ISS flies around the Earth, yet its acceleration is almost $1500$ times smaller. Why?
---
Because the radius of its orbit is enormous. For the Earth the square of the speed is about $15$ times larger, but the radius is about $22\,000$ times larger. In $a_r = \dfrac{v^2}{r}$ the division by the large $r$ strongly outweighs the larger $v^2$. The orbit curves so gently that the direction of the velocity turns very slowly.
:::

**6. What provides the acceleration.** By Newton's second law acceleration requires a force. For circular motion the resultant of the forces must point towards the centre and be of size

$$F_r = m\,a_r = \frac{m v^2}{r}$$

This is the **centripetal force**. It is not a new type of force but a role taken on by a familiar force. For a stone on a string it is the force of the string, for the ISS the attraction of the Earth. How large this attraction is, you learn from the law of gravitation in the next lesson.

*Preveri:* what provides the centripetal force for a car in a circular bend? (Static friction between the tyres and the road.)

In the simulation below (“Uniform circular motion”) set the radius to $1\,\mathrm{m}$ and the period to $2\,\mathrm{s}$. Write down $a_r$, then halve the period to $1\,\mathrm{s}$. Notice that $a_r$ increases fourfold. Finally press “Cut the string” and see in which direction the stone flies off.

## Rešeni primeri

### Example 1: the Earth on its way around the Sun

The Earth moves around the Sun in an approximately circular orbit with a radius of $1.5 \cdot 10^{11}\,\mathrm{m}$. One revolution takes $365$ days. What is its orbital speed?

**Podatki:** $r = 1.5 \cdot 10^{11}\,\mathrm{m}$, $t_0 = 365$ days
**Iščemo:** orbital speed $v$

:::formula
$v = \dfrac{2\pi r}{t_0}$
:::

**Rešitev:**

1. We convert the time to seconds so that the speed is in $\mathrm{m/s}$: $t_0 = 365 \cdot 24 \cdot 3600\,\mathrm{s} = 31\,536\,000\,\mathrm{s} \approx 3.15 \cdot 10^7\,\mathrm{s}$.
2. Circumference of the orbit: $2\pi r = 2\pi \cdot 1.5 \cdot 10^{11}\,\mathrm{m} \approx 9.42 \cdot 10^{11}\,\mathrm{m}$.
3. We divide the distance by the time: $v = \dfrac{9.42 \cdot 10^{11}\,\mathrm{m}}{3.15 \cdot 10^7\,\mathrm{s}} \approx 2.99 \cdot 10^4\,\mathrm{m/s}$.
4. Answer: the Earth flies around the Sun at a speed of approximately $30\,\mathrm{km/s}$. In one second it travels as far as a car on a motorway in approximately $14$ minutes.

### Example 2: acceleration of the space station

The ISS moves at a speed of $7.65\,\mathrm{km/s}$ in a circle with a radius of $6790\,\mathrm{km}$. What is its centripetal acceleration?

**Podatki:** $v = 7.65\,\mathrm{km/s}$, $r = 6790\,\mathrm{km}$
**Iščemo:** centripetal acceleration $a_r$

:::formula
$a_r = \dfrac{v^2}{r}$
:::

**Rešitev:**

1. We convert to base units: $v = 7650\,\mathrm{m/s}$, $r = 6.79 \cdot 10^6\,\mathrm{m}$.
2. Square of the speed: $v^2 = (7650\,\mathrm{m/s})^2 \approx 5.85 \cdot 10^7\,\mathrm{m^2/s^2}$.
3. We divide by the radius: $a_r = \dfrac{5.85 \cdot 10^7\,\mathrm{m^2/s^2}}{6.79 \cdot 10^6\,\mathrm{m}} \approx 8.6\,\mathrm{m/s^2}$.
4. Answer: the acceleration of the station is approximately $8.6\,\mathrm{m/s^2}$, which is almost as much as the acceleration of a stone in free fall near the ground ($9.8\,\mathrm{m/s^2}$). The station is in fact falling towards the Earth all the time, but because of its great speed it keeps “missing” the ground.

### Example 3: a centrifuge for astronauts

Astronauts also use centrifuges to prepare for the large accelerations at launch. Our centrifuge is invented but similar in size to real ones: the cabin is at the end of an arm and moves in a circle with a radius of $8.0\,\mathrm{m}$. The trainer wants the cabin to have a centripetal acceleration of $29.4\,\mathrm{m/s^2}$, which is three times $9.8\,\mathrm{m/s^2}$. What must the speed of the cabin be, and how many revolutions per minute must the arm make? The astronaut has a mass of $80\,\mathrm{kg}$. What horizontal force acts on the astronaut?

**Podatki:** $r = 8.0\,\mathrm{m}$, $a_r = 29.4\,\mathrm{m/s^2}$, $m = 80\,\mathrm{kg}$
**Iščemo:** orbital speed $v$, number of revolutions in one minute and the force $F_r$ on the astronaut

:::formula
From $a_r = \dfrac{v^2}{r}$ it follows that $v = \sqrt{a_r\, r}$; then $t_0 = \dfrac{2\pi r}{v}$ and $F_r = m\,a_r$.
:::

**Rešitev:**

1. This time we know the acceleration and are looking for the speed, so we rearrange the equation: $v^2 = a_r\, r = 29.4\,\mathrm{m/s^2} \cdot 8.0\,\mathrm{m} = 235.2\,\mathrm{m^2/s^2}$.
2. We take the square root: $v = \sqrt{235.2}\,\mathrm{m/s} \approx 15.3\,\mathrm{m/s}$, which is about $55\,\mathrm{km/h}$.
3. The period from the circumference and the speed: $2\pi r \approx 50.3\,\mathrm{m}$, so $t_0 = \dfrac{50.3\,\mathrm{m}}{15.3\,\mathrm{m/s}} \approx 3.3\,\mathrm{s}$.
4. Revolutions per minute: $\dfrac{60\,\mathrm{s}}{3.3\,\mathrm{s}} \approx 18$.
5. The force on an astronaut with a mass of $80\,\mathrm{kg}$, because acceleration requires a force: $F_r = m\,a_r = 80\,\mathrm{kg} \cdot 29.4\,\mathrm{m/s^2} \approx 2350\,\mathrm{N}$. This is the horizontal part of the force of the seat and points towards the axis; the vertical part of the force of the seat at the same time supports the astronaut's weight.
6. Answer: the cabin must move at a speed of approximately $15\,\mathrm{m/s}$, and the arm must make about $18$ revolutions per minute. We write the acceleration $3 \cdot 9.8\,\mathrm{m/s^2}$ as $3\,g$, where $g = 9.8\,\mathrm{m/s^2}$. At the same time the astronaut also feels their own weight, i.e. $1\,g$ vertically down. The two directions are perpendicular, so by Pythagoras' theorem the total sensation is $\sqrt{3^2 + 1^2}\,g \approx 3.2\,g$.

### Example 4: now it's your turn

Phobos, the larger moon of Mars, moves around Mars in a circle with a radius of $9380\,\mathrm{km}$. One revolution takes $7.65\,\mathrm{h}$. What are its orbital speed and centripetal acceleration?

**Podatki:** $r = 9380\,\mathrm{km}$, $t_0 = 7.65\,\mathrm{h}$
**Iščemo:** orbital speed $v$ and centripetal acceleration $a_r$

:::formula
$v = \dfrac{2\pi r}{t_0}$, then $a_r = \dfrac{v^2}{r}$
:::

**Rešitev:**

1. We convert the units: $r = 9.38 \cdot 10^6\,\mathrm{m}$, $t_0 = 7.65 \cdot 3600\,\mathrm{s} = 27\,540\,\mathrm{s}$.
2. Circumference of the orbit: $2\pi r \approx 5.89 \cdot 10^7\,\mathrm{m}$.
3. Calculate $v$ and then $a_r$ yourself, then check:

:::premisli
What are $v$ and $a_r$?
---
$v = \dfrac{5.89 \cdot 10^7\,\mathrm{m}}{27\,540\,\mathrm{s}} \approx 2140\,\mathrm{m/s}$ and $a_r = \dfrac{(2140\,\mathrm{m/s})^2}{9.38 \cdot 10^6\,\mathrm{m}} \approx 0.49\,\mathrm{m/s^2}$.
:::

## Pogoste napake

- **“The velocity is constant, so there is no acceleration.”** Only the magnitude of the velocity is constant. The direction changes all the time, and that is a change of velocity too. So every circular motion has an acceleration $a_r = \dfrac{v^2}{r}$.
- **“The acceleration points outwards.”** In a car in a bend you do feel “thrown” towards the outer side. But this is not an outward force; it is your body, which would like to continue straight on. The acceleration and the resultant force point towards the centre.
- **“When the string breaks, the stone flies radially outwards.”** It flies along the tangent, in the direction of the velocity at that moment, because no horizontal force acts on it any more.
- **Double the speed, double the acceleration.** In $a_r = \dfrac{v^2}{r}$ the speed is squared: twice the speed means four times the acceleration.
- **Mixing units.** A radius in kilometres and a time in minutes or days give meaningless results. Before calculating, convert everything to metres and seconds.

## Povzetek

- Uniform circular motion: equally long arcs in equal times. Period $t_0$, frequency $\nu = \dfrac{1}{t_0}$.
- Orbital speed: $v = \dfrac{2\pi r}{t_0}$; the velocity points along the tangent and its direction changes all the time.
- Centripetal (radial) acceleration points towards the centre: $a_r = \dfrac{v^2}{r}$.
- Circular motion requires a resultant force towards the centre, $F_r = \dfrac{m v^2}{r}$; this role is taken on by a familiar force (a string, static friction, gravitation).
- Without this force the body continues in a straight line along the tangent.

## Drugače: Na sliki

The circle below has a radius of $1.2$ units, and the body on it moves clockwise. Two arrows start from the body: the velocity $\vec v$ and the acceleration $\vec a_r$. We measure the angle from the right-hand side of the circle anticlockwise, as in mathematics. The printed picture shows the body at an angle of $60°$. The body moves clockwise, so its angle decreases with time. In the app, therefore, move the angle slider from $360°$ towards $0°$ and follow the arrows.

:::risba graf
opis: A circle with centre S. A body moves around it clockwise. In the app a slider moves the body along the circle; the chosen angle is {k} degrees. Two arrows point from the body: the velocity v along the tangent and the acceleration aᵣ along the radius towards S. The arrows are perpendicular at every angle.
x: 0 .. 4 | 4 |
y: 0 .. 4 | 4 |
enako: da
oznake: ne
mreža: ne
drsnik: k | 0 .. 360 | 15 | 60 | angle of the body in degrees
krog: 2; 2 | 1,2 | siva
točka: 2; 2 | S | pod
puščica: 2 + 1,2*cos(k*pi/180); 2 + 1,2*sin(k*pi/180) -> 2 + 1,2*cos(k*pi/180) + 0,7*sin(k*pi/180); 2 + 1,2*sin(k*pi/180) - 0,7*cos(k*pi/180) | | | modra
napis: 2 + 1,2*cos(k*pi/180) + 0,95*sin(k*pi/180); 2 + 1,2*sin(k*pi/180) - 0,95*cos(k*pi/180) | v | sredina
puščica: 2 + 1,2*cos(k*pi/180); 2 + 1,2*sin(k*pi/180) -> 2 + 0,5*cos(k*pi/180); 2 + 0,5*sin(k*pi/180) | | | oranžna
napis: 2 + 0,85*cos(k*pi/180) - 0,25*sin(k*pi/180); 2 + 0,85*sin(k*pi/180) + 0,25*cos(k*pi/180) | a_r | sredina
točka: 2 + 1,2*cos(k*pi/180); 2 + 1,2*sin(k*pi/180)
podnapis: Body at an angle of {k}°: v along the tangent, aᵣ towards the centre.
:::

Notice two things. The arrow $\vec v$ is always perpendicular to the radius, while the arrow $\vec a_r$ always lies on the radius and points to the centre. The two arrows are perpendicular to each other all the time. That is why the acceleration neither increases nor decreases the speed, but only turns the velocity.

## Drugače: Bolj natančno

**Angular velocity.** The radius pointing to the body turns through a full angle $2\pi$ in the time $t_0$. The **angular velocity** is $\omega = \dfrac{2\pi}{t_0}$, unit $\mathrm{rad/s}$, which is the same as $\mathrm{s^{-1}}$. Because $v = \dfrac{2\pi r}{t_0}$, we have $v = \omega r$.

**Derivation of $a_r = \dfrac{v^2}{r}$.** In a short time $\Delta t$ the body travels along an arc of length $v\,\Delta t$, and the radius turns through a small angle $\varphi$. The velocity vector turns through the same angle. We have two isosceles triangles with the same apex angle:

- one from two radii $r$ and the chord, which is almost equal to the arc $v\,\Delta t$;
- one from two velocities $v$ and the change of velocity $\Delta v$.

:::risba skica
opis: On the left is a triangle from the centre S: two radii r enclose the angle φ, between their ends is a chord labelled v·Δt, and above it a dashed arc of the circle. On the right the velocities v before and after the displacement are drawn from the point O, equally long and enclosing the same angle φ. The arrow Δv goes from the end of the first velocity to the end of the second, vertically down. Both triangles are isosceles with the same apex angle φ, so they are similar. In the picture the angle is enlarged to 40 degrees so that it can be seen better.
območje: -6,2; -2 .. 3,8; 2,2
črta: -4; -1,5 -> -5,03; 1,32 | modra
črta: -4; -1,5 -> -2,97; 1,32 | modra
črta: -5,03; 1,32 -> -2,97; 1,32 | debelo
črta: -5,03; 1,32 -> -4,52; 1,45 -> -4; 1,5 -> -3,48; 1,45 -> -2,97; 1,32 | črtkano
točka: -4; -1,5 | S | pod
napis: -4,51; -0,09 | r | levo
napis: -3,49; -0,09 | r | desno
napis: -4; -0,8 | φ | sredina
napis: -4; 1,1 | v·Δt | pod
točka: 0; 0 | O | levo
puščica: 0; 0 -> 2,82; 1,03 | v | nad | modra
puščica: 0; 0 -> 2,82; -1,03 | v | pod | modra
puščica: 2,82; 1,03 -> 2,82; -1,03 | Δv | desno | oranžna
napis: 0,9; 0 | φ | sredina
podnapis: On the left the radii and the chord, on the right the velocities and Δv: the same angle φ, similar triangles.
:::

The triangles are similar, so $\dfrac{\Delta v}{v} \approx \dfrac{v\,\Delta t}{r}$. For a very short $\Delta t$ it follows that $a_r = \dfrac{\Delta v}{\Delta t} = \dfrac{v^2}{r}$.

**Other forms.** With $v = \omega r$ we get $a_r = \omega^2 r = \dfrac{4\pi^2 r}{t_0^2}$. Whether $a_r$ increases or decreases with the radius depends on what stays the same. For the same period (for example points on the same rotating disc) $a_r \propto r$. For the same orbital speed $a_r \propto \dfrac{1}{r}$.

## Preveri se

? A body moves in a circle clockwise and is just at point $P$ at the top of the circle. Which arrow in the picture shows the direction of its acceleration?
:::risba skica
opis: A circle with centre S. The body P is at the top of the circle and moves clockwise. Four arrows start from P: A vertically up, B horizontally to the right, C vertically down and D obliquely down and to the right.
območje: -3; -2,6 .. 3; 3,6
krog: 0; 0 | 2 | siva
točka: 0; 0 | S | pod
točka: 0; 2 | P | nad levo
puščica: 0; 2 -> 0; 3,3 | A | desno
puščica: 0; 2 -> 1,4; 2 | B | nad
puščica: 0; 2 -> 0; 0,7 | C | levo
puščica: 0; 2 -> 1; 1 | D | desno
:::
- Arrow $A$.
~ This is the feeling of being “thrown outwards” in a bend. The acceleration in circular motion points towards the centre, not away from it.
- Arrow $B$.
~ Arrow $B$ points along the tangent: this is the direction of the velocity. An acceleration in the direction of the velocity would speed the body up, but in uniform circular motion the magnitude of the velocity does not change.
+ Arrow $C$.
- Arrow $D$.
~ The acceleration has no part in the direction of the velocity, so it is not tilted forwards. In uniform circular motion it is perpendicular to the velocity.
> The velocity points along the tangent ($B$), while the centripetal acceleration always points along the radius towards the centre $S$, i.e. down ($C$).

? Why does the ISS have an acceleration even though it always flies at the same speed?
- Because there is no gravity at its altitude.
~ At the altitude of the ISS the attraction of the Earth is still very strong. It is precisely this attraction that gives it its centripetal acceleration.
- Because its engines keep accelerating it forwards.
~ It uses its engines only occasionally to correct its orbit. The acceleration in circular motion points towards the centre, not forwards.
- It has no acceleration, because its velocity is constant.
~ Only the magnitude of the velocity is constant. A change of direction is also a change of the velocity vector.
+ Because the direction of its velocity changes all the time.
> Acceleration describes the change of the velocity vector. In circular motion the direction changes, so the acceleration $a_r = \dfrac{v^2}{r}$ points towards the centre of the Earth.

? The Moon goes around the Earth in approximately $30$ days at a distance of approximately $400\,000\,\mathrm{km}$. Without a calculator, estimate its orbital speed in $\mathrm{m/s}$.
= 1000 m/s | 200
~ 1.5·10^2 | You divided the radius by the time. In one revolution the Moon travels the whole circumference $2\pi r$, not just $r$.
~ 5·10^2 | You used half the circumference $\pi r$. One revolution is the whole circumference $2\pi r$.
~ 1 | This is the speed in $\mathrm{km/s}$. Enter the answer in $\mathrm{m/s}$.
> $v = \dfrac{2\pi r}{t_0} \approx \dfrac{2.5 \cdot 10^9\,\mathrm{m}}{2.6 \cdot 10^6\,\mathrm{s}} \approx 1000\,\mathrm{m/s}$. A calculation with these data gives about $970\,\mathrm{m/s}$; with the exact data from the table ($27.3$ days, $384\,000\,\mathrm{km}$) you get $1.02\,\mathrm{km/s}$.

? A satellite moves at a speed of $7.8\,\mathrm{km/s}$ in a circle with a radius of $6700\,\mathrm{km}$. How many minutes does one revolution take?
= 90 min | 1
~ 45 | You used the distance $\pi r$, which is half the circumference. One revolution is the whole circumference $2\pi r$.
~ 5.4·10^3 | This is the period in seconds. Divide by $60$ to get minutes.
~ 5.4 | You got $5.4$, which is too little both for seconds and for minutes. You put in the radius in kilometres but the speed in metres per second. First convert everything to metres and seconds.
~ 0.09 | This is $5.4\,\mathrm{s}$ converted to minutes. You put in the radius in kilometres but the speed in metres per second. First convert everything to metres and seconds.
> $t_0 = \dfrac{2\pi r}{v} = \dfrac{2\pi \cdot 6.7 \cdot 10^6\,\mathrm{m}}{7800\,\mathrm{m/s}} \approx 5400\,\mathrm{s} = 90\,\mathrm{min}$.

? The picture shows an astronaut centrifuge from above. The arm rotates uniformly, and on it are two cabins, $K_1$ at distance $r$ and $K_2$ at distance $2r$ from the axis. How many times larger is the centripetal acceleration of $K_2$ than that of $K_1$?
:::risba skica
opis: View from above. An arm goes horizontally to the right from the centre S. There are two cabins on it: K₁ at distance r from S and K₂ at the end, at distance 2r. The circles show the paths of the two cabins. Both cabins make one revolution in the same time.
območje: -4,6; -4,6 .. 4,6; 4,6
krog: 0; 0 | 4 | siva
krog: 0; 0 | 2 | siva
črta: 0; 0 -> 4; 0 | debelo
točka: 0; 0 | S | levo
točka: 2; 0 | K_1 | nad desno
točka: 4; 0 | K_2 | nad levo
napis: 1; 0 | r | pod
napis: 3; 0 | r | pod
:::
- The same.
~ With the same period, a body on a larger radius travels a longer distance, so it is faster and the acceleration changes.
- Half as large.
~ In $a_r = \dfrac{v^2}{r}$ you considered only the larger $r$. But with the same $t_0$ the speed doubles too.
- Four times as large.
~ The speed does double and is squared, but you forgot that $r$ in the denominator doubles too.
+ Twice as large.
> The cabins have the same period, so $K_2$ is twice as fast. The square of the speed is four times larger and the radius twice as large: $a_r$ is $\dfrac{4}{2} = 2$ times larger. $a_r = \dfrac{4\pi^2 r}{t_0^2}$ says the same.

? A stone on a string moves in a circle clockwise in a horizontal plane; you are looking at the picture from above. When the stone is at point $P$, the string breaks. Along which arrow does it fly off?
:::risba skica
opis: View from above. The circle with centre S is the path of the stone, which moves clockwise. The dashed string goes from S to the stone P at the top of the circle. Three arrows start from P: A vertically up, away from S; B horizontally to the right, along the tangent; C obliquely up and to the right.
območje: -3; -2,6 .. 3; 3,6
krog: 0; 0 | 2 | siva
črta: 0; 0 -> 0; 2 | črtkano
točka: 0; 0 | S | pod
točka: 0; 2 | P | nad levo
puščica: 0; 2 -> 0; 3,3 | A | levo
puščica: 0; 2 -> 1,4; 2 | B | pod
puščica: 0; 2 -> 1; 3 | C | desno
:::
- Arrow $A$.
~ It seems that the stone “pulls outwards”, but no outward force acts on it. Without the string it continues in the direction in which it was moving.
+ Arrow $B$.
- Arrow $C$.
~ This is a mixture of the direction of the velocity and an “outward force”. There is no outward force, so the stone keeps only the direction of its velocity along the tangent.
- None: the stone continues along the circle.
~ A curved path requires a force towards the centre. When the string no longer pulls, the direction of the velocity does not turn.
> At point $P$ the velocity points along the tangent, to the right. By Newton's first law, without a horizontal force the stone continues in a straight line in this direction, along arrow $B$.

? Order the circular motions from the largest to the smallest centripetal acceleration.
1. $v = 4\,\mathrm{m/s}$, $r = 2\,\mathrm{m}$
2. $v = 2\,\mathrm{m/s}$, $r = 1\,\mathrm{m}$
3. $v = 1.5\,\mathrm{m/s}$, $r = 0.75\,\mathrm{m}$
4. $v = 1\,\mathrm{m/s}$, $r = 0.5\,\mathrm{m}$
> By $a_r = \dfrac{v^2}{r}$: $\dfrac{16}{2} = 8$, $\dfrac{4}{1} = 4$, $\dfrac{2.25}{0.75} = 3$ and $\dfrac{1}{0.5} = 2$ (all in $\mathrm{m/s^2}$). The ratio $\dfrac{v}{r}$ is the same for all four, but the speed counts squared.

<<RACUN
vrednost: 1/4 | 0.25
vrednost: 2*pi*(6.79*10^6)/5580 | 7645.7
vrednost: 7646^2/(6.79*10^6) | 8.61
vrednost: 2*pi*(42.2*10^6)/86400 | 3068.9
vrednost: 2*pi*(3.84*10^8)/(27.3*86400) | 1022.9
vrednost: 2*pi*(1.5*10^11)/(365*86400) | 29885.8
vrednost: 7650^2/(6.79*10^6) | 8.62
vrednost: 29.4*8 | 235.2
vrednost: sqrt(235.2) | 15.34
vrednost: 60/(2*pi*8/sqrt(235.2)) | 18.31
vrednost: 2*pi*(9.38*10^6)/27540 | 2140.0
vrednost: 2140^2/(9.38*10^6) | 0.488
vrednost: 2*pi*(4*10^8)/(30*86400) | 969.6
vrednost: 2*pi*(6.7*10^6)/7800/60 | 89.95
vrednost: 80*29.4 | 2352
vrednost: 1.5^2/0.75 | 3
vrednost: 16/6.8 | 2.35
vrednost: 64/6.8 | 9.41
vrednost: sqrt(3^2+1^2) | 3.16
vrednost: 4*10^8/(30*86400) | 154.3
vrednost: pi*4*10^8/(30*86400) | 484.8
vrednost: 2*pi*(6.7*10^6)/7800 | 5397
vrednost: 130*14/60 | 30.3
>>

:::simboli
v | orbital speed | v = \dfrac{2\pi r}{t_0} | m/s | constant magnitude, the direction changes
r | radius of the circle | | m
t_0 | period | t_0 = \dfrac{2\pi r}{v} | s | time for one complete revolution
a_r | radial (centripetal) acceleration | a_r = \dfrac{v^2}{r} | m/s^2 | points towards the centre
F_r | resultant force towards the centre | F_r = m\,a_r = \dfrac{m v^2}{r} | N
\nu | frequency | \nu = \dfrac{1}{t_0} | s^{-1} | $1\,\mathrm{s^{-1}} = 1\,\mathrm{Hz}$
\omega | angular velocity | \omega = \dfrac{2\pi}{t_0} | rad/s | $1\,\mathrm{rad/s} = 1\,\mathrm{s^{-1}}$; $v = \omega r$ holds
m | mass | | kg
:::
