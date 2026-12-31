---
izvirnik: 820f3aad572b
stanje: preverjeno
demo: prosti-pad
avtor: AI
---

## Zakaj se tega učimo

Hold a ruler by its top end. Ask a friend to keep their thumb and index finger open at the $0$ mark, without touching the ruler. Let it go without warning. Your friend catches it only after noticing the movement, and by then the ruler has fallen approximately $20\,\text{cm}$. From this one length you will calculate your friend's reaction time, without a stopwatch.

You can measure falling more precisely with a phone. Place it next to a metre rule, film the fall of a ball in slow motion and count the frames. Both experiments show the same thing: a dropped body does not fall at a constant speed but faster and faster. This is uniformly accelerated motion, which you already know ($v = v_0 + at$, $s = v_0 t + \dfrac{at^2}{2}$). The only new thing is that here the acceleration has a special name and a known value.

With these equations you can calculate how fast a diver from the $10$-metre platform enters the water, how high a ball flies and even the acceleration due to gravity from a phone video.

## Razlaga

**1. Free fall.** Free fall is the motion of a body that we drop (its initial velocity is $0$) and on which only its weight acts. We neglect air resistance.

*Hiter preizkus:* is a ball that you throw downwards in free fall? (By our narrower definition no, because its initial velocity is not $0$. The acceleration, however, is the same, $g$.)

**2. Acceleration due to gravity.** A slow-motion video with $240$ frames per second shows how a dropped body falls. The picture shows the position of a dropped ball in every $24\text{th}$ frame, that is, every tenth of a second (the positions are rounded; a real video differs by a millimetre or so):

:::risba skica
opis: Five successive positions of a dropped ball, drawn vertically from top to bottom at intervals of 0.1 s, as shown by a slow-motion video. At 0 s the ball is at 0 cm, at 0.1 s at 4.9 cm, at 0.2 s at 19.6 cm, at 0.3 s at 44.1 cm and at 0.4 s at 78.4 cm below the release point. On the left are the distances between neighbouring positions: 4.9 cm, 14.7 cm, 24.5 cm and 34.3 cm.
območje: 0; 0 .. 7,4; 9,4
enota: 40
črta: 2,4; 8,5 -> 4; 8,5 | siva
črta: 3,2; 8,5 -> 3,2; 0,66 | siva črtkano
krog: 3,2; 8,5 | 0,15 | modra polno
krog: 3,2; 8,01 | 0,15 | modra polno
krog: 3,2; 6,54 | 0,15 | modra polno
krog: 3,2; 4,09 | 0,15 | modra polno
krog: 3,2; 0,66 | 0,15 | modra polno
napis: 3,7; 8,8 | 0 s: 0 cm | desno
napis: 3,7; 8,01 | 0.1 s: 4.9 cm | desno
napis: 3,7; 6,54 | 0.2 s: 19.6 cm | desno
napis: 3,7; 4,09 | 0.3 s: 44.1 cm | desno
napis: 3,7; 0,66 | 0.4 s: 78.4 cm | desno
napis: 2,8; 8,25 | 4.9 cm | levo | oranžna
napis: 2,8; 7,27 | 14.7 cm | levo | oranžna
napis: 2,8; 5,31 | 24.5 cm | levo | oranžna
napis: 2,8; 2,37 | 34.3 cm | levo | oranžna
podnapis: Right: time and depth below the release point. Left: distance between two neighbouring positions.
:::

The distances between the positions are $4.9$; $14.7$; $24.5$ and $34.3\,\text{cm}$, in the ratio $1 : 3 : 5 : 7$. Each is $9.8\,\text{cm}$ longer than the previous one. The average speeds in successive tenths of a second are therefore $0.49$; $1.47$; $2.45$ and $3.43\,\mathrm{m/s}$: each is $0.98\,\mathrm{m/s}$ higher than the previous one. The speed increases uniformly, the acceleration is constant:

$$a = \frac{0.98\,\mathrm{m/s}}{0.1\,\text{s}} = 9.8\,\mathrm{\frac{m}{s^2}}$$

We call it the **acceleration due to gravity** $g$. More precise measurements give

$$g \approx 9.81\,\mathrm{\frac{m}{s^2}}.$$

So the speed of a falling body increases by $9.81\,\mathrm{m/s}$ every second: after $1\,\text{s}$ it is $9.81\,\mathrm{m/s}$, after $2\,\text{s}$ it is $19.62\,\mathrm{m/s}$, after $3\,\text{s}$ it is $29.43\,\mathrm{m/s}$. Over the Earth $g$ varies slightly: from $9.78\,\mathrm{m/s^2}$ at the equator to $9.83\,\mathrm{m/s^2}$ at the poles.

The acceleration is the same for all bodies, heavy and light, if we neglect air resistance. Without air a stone and a feather would fall equally fast.

:::premisli
You drop a phone and a feather at the same moment from the same height in a room. Which lands first? And what would happen in a tube from which we had pumped out the air?
---
In the room the phone, because the air slows the feather down a lot. In the tube without air they land at the same time: both have the acceleration $g$, and mass plays no part.
:::

The experiment was also done on the Moon, where there is no air: in 1971 the astronaut David Scott dropped a hammer and a feather at the same moment. They hit the ground at the same time.

**3. The equations of free fall.** We denote the depth below the release point by $h$ (the axis points downwards). From the equations for uniformly accelerated motion with $v_0 = 0$ and $a = g$ we get:

$$v = g\,t \qquad h = \frac{g\,t^2}{2}$$

$$v^2 = 2\,g\,h$$

Where does the half in the second equation come from? The speed increases from $0$ to $g\,t$, so the body does not fall $g\,t \cdot t$ but less. The distance is the area under the $v(t)$ graph, as in every accelerated motion. Here it is a triangle with base $t$ and height $g\,t$:

$$h = \frac{1}{2} \cdot t \cdot g\,t = \frac{g\,t^2}{2}$$

:::risba graf
opis: A graph of speed against time for free fall: the line v = g t through the origin. The triangle under the line from time 0 to the chosen time t is shaded; its area is the distance. In the app t is changed with a slider from 1 s to 3 s. The selected value is t = {t} s: the speed is {9.81*t:.2} m/s, and the area of the triangle (the distance) is {4.905*t*t:.2} m.
x: 0 .. 3,5 | 0,5 | t [s]
y: 0 .. 35 | 5 | v [m/s]
drsnik: t | 1 .. 3 | 0,5 | 3 | falling time t in seconds
lik: 0; 0 -> t; 0 -> t; 9.81*t | oranžna
f: 9.81*x | modra
točka: t; 9.81*t | {9.81*t:.2} m/s | nad levo
napis: 2*t/3; 9.81*t/4 | distance
podnapis: t = {t} s: speed {9.81*t:.2} m/s, distance {4.905*t*t:.2} m
:::

The picture shows $t = 3\,\text{s}$: the speed is $29.43\,\mathrm{m/s}$, and the area of the triangle is $\dfrac{1}{2} \cdot 3 \cdot 29.43 \approx 44.15\,\text{m}$. In the app, move the slider from $3\,\text{s}$ to $1.5\,\text{s}$. Notice: the speed halves (to $14.72\,\mathrm{m/s}$), but the distance drops to a quarter (to $11.04\,\text{m}$), because both the base and the height of the triangle get shorter.

The third equation comes from eliminating time. We use it when the time is not known.

:::premisli
The ruler from the introduction falls $20\,\text{cm}$ before your friend catches it. Is the reaction time closer to $0.02\,\text{s}$; $0.2\,\text{s}$ or $2\,\text{s}$? Predict it, then calculate.
---
Closer to $0.2\,\text{s}$. From $h = \dfrac{g t^2}{2}$ it follows that $t = \sqrt{\dfrac{2h}{g}} = \sqrt{\dfrac{0.40}{9.81}} \approx 0.20\,\text{s}$. We first converted the height into metres. You can see this in the picture of the ball's positions: after $0.2\,\text{s}$ the ball is $19.6\,\text{cm}$ lower.
:::

**4. Vertical throw upwards.** We throw a body upwards with an initial velocity $v_0$. We now point the $y$ axis **upwards**. The acceleration points downwards, so $a = -g$:

$$v = v_0 - g\,t$$

$$y = v_0\,t - \frac{g\,t^2}{2}$$

At first the velocity decreases, at the top it becomes $0$, and then the body falls back (the velocity is negative). The graph shows the throw with $v_0 = 14\,\mathrm{m/s}$ from Example 2:

:::risba graf
opis: A graph of velocity against time for a ball thrown upwards with an initial velocity of 14 m/s. The line falls from 14 m/s at time 0 to 0 at 1.43 s (the top) and on to approximately −14 m/s at 2.85 s, when the ball is back in the hand; the points are labelled “top 1.43 s” and “2.85 s”. Two equally large triangles between the line and the t axis are shaded: above the axis from time 0 to the top (labelled “up 10 m”) and below the axis from the top to the return (labelled “down 10 m”).
x: 0 .. 3,5 | 0,5 | t [s]
y: -15 .. 15 | 5 | v [m/s]
lik: 0; 0 -> 1,43; 0 -> 0; 14 | oranžna
lik: 1,43; 0 -> 2,85; 0 -> 2,85; -13,96 | zelena
f: 14-9.81*x | modra | 0 .. 2,85
napis: 0,5; 3 | up 10 m
napis: 2,3; -3 | down 10 m
točka: 1,43; 0 | top 1.43 s | nad desno
točka: 2,85; -13,96 | 2,85 s | desno
napis: 2,75; -14 | −14 m/s | levo
:::

The gradient of the line is the same everywhere, $-g$: the velocity decreases by $9.81\,\mathrm{m/s}$ every second, even when it is already negative.

*Hiter preizkus:* what does the point where the line crosses the $t$ axis mean? (The velocity is zero; the ball is at the top.)

**5. The highest point.** At the top $v = 0$. From $0 = v_0 - g\,t$ we get the time of rise:

$$t_\text{top} = \frac{v_0}{g}$$

We put this time into the equation for $y$:

$$h_\text{max} = v_0 \cdot \frac{v_0}{g} - \frac{g}{2} \cdot \frac{v_0^2}{g^2}$$

In the second term we cancel $g$ and get the maximum height:

$$h_\text{max} = \frac{v_0^2}{g} - \frac{v_0^2}{2g} = \frac{v_0^2}{2g}$$

The $v(t)$ graph above tells us the same: the height is the area of the triangle above the $t$ axis, $\dfrac{1}{2} \cdot 1.43 \cdot 14 \approx 10\,\text{m}$. The triangle below the axis is equally large: the ball comes down by $10\,\text{m}$. The displacement is therefore $0$, but the distance travelled is $20\,\text{m}$.

The graph below shows the height of the ball during the flight, $y(t)$. For $v_0 = 14\,\mathrm{m/s}$ the top is reached after $1.43\,\text{s}$ at a height of $9.99\,\text{m}$:

:::risba graf
opis: A graph of height against time for a vertical throw upwards: a parabola that starts at the origin, reaches the top and returns to height 0. In the app the initial velocity is changed with a slider from 8 m/s to 20 m/s. The selected value is {v} m/s: the top is reached after {v/9.81:.2} s at a height of {v*v/19.62:.2} m, and the ball returns after {v/4.905:.2} s.
x: 0 .. 5 | 0,5 | t [s]
y: 0 .. 25 | 5 | y [m]
drsnik: v | 8 .. 20 | 1 | 14 | initial velocity in m/s
f: v*x - 4.905*x*x | modra
črta: v/9.81; 0 -> v/9.81; v*v/19.62 | siva črtkano
točka: v/9.81; v*v/19.62 | top | nad
točka: v/4.905; 0
podnapis: Initial velocity {v} m/s: top after {v/9.81:.2} s at a height of {v*v/19.62:.2} m, return after {v/4.905:.2} s
:::

In the app, set the slider to $10\,\mathrm{m/s}$ and then to $20\,\mathrm{m/s}$. Notice: at twice the initial velocity the top comes twice as late (after $1.02\,\text{s}$ and after $2.04\,\text{s}$), but the height is four times larger ($5.10\,\text{m}$ and $20.39\,\text{m}$), because the equation contains $v_0^2$.

The parabola is symmetrical. The time of rise equals the time of falling back to the same height. The whole flight until the return to the starting point takes $\dfrac{2v_0}{g}$. On return the velocity is equal in size to $v_0$ and directed downwards.

**6. The acceleration at the top is not zero.** On the way up, at the top and on the way down the acceleration is the same all the time: $g$, directed downwards. At the top the body has zero velocity, but not zero acceleration.

In the app, in the simulation “Vertical throw” below, set the initial velocity to $14\,\mathrm{m/s}$ as in Example 2 (the height is labelled $h$ there), press “Throw” and just before the top press “Stop”. Predict: will the velocity arrow jump at the top or pass smoothly through zero? Then press “Throw” again: the arrow gets shorter, disappears and grows downwards. Then switch to the $v(t)$ graph: the line passes through zero without a break.

**7. Signs.** Before calculating, choose the direction of the axis and do not change it in the middle of a problem. Whatever points in the direction of the axis is positive; whatever points the opposite way is negative:

| Quantity | Axis upwards | Axis downwards |
|---|---|---|
| acceleration | $-g$ | $+g$ |
| velocity when rising | positive | negative |
| velocity when falling | negative | positive |
| position below the origin | negative | positive |

For free fall we pointed the axis downwards, for a throw upwards we pointed it upwards; that is where the minus in front of $g$ comes from. If we throw a body downwards with an initial velocity $v_0$ (vertical throw downwards), we point the axis downwards and add both terms: $v = v_0 + g\,t$, $h = v_0\,t + \dfrac{g\,t^2}{2}$.

Check it with a stone: you throw it down from a bridge at $5\,\mathrm{m/s}$. How fast is it and how deep is it after $2\,\text{s}$? ($v = 5 + 9.81 \cdot 2 = 24.62\,\mathrm{m/s}$, $h = 5 \cdot 2 + 4.905 \cdot 2^2 = 29.62\,\text{m}$. Anyone who forgets $v_0$ gets only $19.62\,\text{m}$.)

## Rešeni primeri

### Example 1: a dive from a platform (height → time and speed)

The Olympic diving platform is $10\,\text{m}$ above the water. A diver steps off the edge; her initial velocity in the vertical direction is approximately $0$ (in reality she pushes off slightly upwards, so the flight is a little longer). How long does she fall, and at what speed does she enter the water? Neglect air resistance.

**Podatki:** $h = 10\,\text{m}$, $v_0 = 0$, $g = 9.81\,\mathrm{m/s^2}$, air resistance neglected
**Iščemo:** the falling time $t$ and the speed $v$ at the water

:::formula
Free fall: from $h = \dfrac{g t^2}{2}$ it follows that $t = \sqrt{\dfrac{2h}{g}}$; then $v = g\,t$ (check: $v^2 = 2\,g\,h$)
:::

**Rešitev:**

1. The initial velocity is $0$, so this is free fall. The height is known, so from $h = \dfrac{g t^2}{2}$ we find the time.
2. We put in the numbers: $t = \sqrt{\dfrac{2 \cdot 10}{9.81}} \approx \sqrt{2.039} \approx 1.43\,\text{s}$.
3. The speed increases uniformly, so $v = g\,t = 9.81 \cdot 1.43 \approx 14.0\,\mathrm{m/s}$.
4. We check without the time: $v^2 = 2 \cdot 9.81 \cdot 10 = 196.2$, $\sqrt{196.2} \approx 14.0\,\mathrm{m/s}$. ✓

**Odgovor:** the diver falls for approximately $1.4\,\text{s}$ and enters the water at a speed of approximately $14\,\mathrm{m/s}$, which is about $50\,\mathrm{km/h}$.

### Example 2: a ball thrown upwards

We throw a ball vertically upwards at a speed of $14.0\,\mathrm{m/s}$. How high does it fly, when does it reach the top and when does it fall back into the hand?

**Podatki:** $v_0 = 14.0\,\mathrm{m/s}$ (upwards), $g = 9.81\,\mathrm{m/s^2}$, at the top $v = 0$
**Iščemo:** the maximum height $h_\text{max}$, the time of rise $t_\text{top}$ and the time of return to the hand

:::formula
$t_\text{top} = \dfrac{v_0}{g}$, $h_\text{max} = \dfrac{v_0^2}{2g}$, the whole flight takes $2\,t_\text{top}$ (check: $y = v_0\,t - \dfrac{g t^2}{2}$)
:::

**Rešitev:**

1. At the top $v = 0$. The time of rise: $t_\text{top} = \dfrac{v_0}{g} = \dfrac{14.0}{9.81} \approx 1.43\,\text{s}$.
2. The height: $h_\text{max} = \dfrac{v_0^2}{2g} = \dfrac{14.0^2}{2 \cdot 9.81} = \dfrac{196}{19.62} \approx 9.99\,\text{m}$.
3. The time of falling back equals the time of rise, so the total time is $\dfrac{2 v_0}{g} = \dfrac{28.0}{9.81} \approx 2.85\,\text{s}$ (we calculate with the unrounded time of rise).
4. We check with the equation for the height at $t = 2.85\,\text{s}$: $14.0 \cdot 2.85 - 4.905 \cdot 2.85^2 \approx 39.90 - 39.84 = 0.06\,\text{m} \approx 0$. ✓ (there is a difference because $2.85\,\text{s}$ is rounded)

**Odgovor:** the ball flies approximately $10.0\,\text{m}$ high, reaches the top after $1.43\,\text{s}$ and returns after $2.85\,\text{s}$.

That the numbers are the same as for the platform is no coincidence. A ball thrown at $14\,\mathrm{m/s}$ rises $10\,\text{m}$; a body that falls $10\,\text{m}$ reaches $14\,\mathrm{m/s}$. Rising is falling seen backwards in time.

### Example 3: a throw from the edge of a building (two parts of the motion)

From the edge of a building that is $25\,\text{m}$ high, we throw a stone vertically upwards at a speed of $10\,\mathrm{m/s}$. After what time does it hit the ground, and at what speed?

**Podatki:** $y_0 = 25\,\text{m}$ (height of the building), $v_0 = 10\,\mathrm{m/s}$ (upwards), $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the time $t$ until it hits the ground and the speed $v$ on impact

:::formula
Rise: $t_1 = \dfrac{v_0}{g}$, height gained $\dfrac{v_0^2}{2g}$. Free fall from the top: $t_2 = \sqrt{\dfrac{2h}{g}}$, $v = g\,t_2$. In total: $t = t_1 + t_2$ (check: $v^2 = v_0^2 + 2as$)
:::

**Rešitev:**

1. **We divide the motion.** The stone first rises to the top, then falls freely from the top to the ground. We already know how to calculate both parts.
2. **Rise.** Time: $t_1 = \dfrac{10}{9.81} \approx 1.02\,\text{s}$. Height gained above the edge: $\dfrac{10^2}{2 \cdot 9.81} \approx 5.10\,\text{m}$.
3. **Height of the top above the ground.** $h \approx 25 + 5.10 = 30.10\,\text{m}$. This is how far the stone falls from the top to the ground.
4. **Free fall from the top.** At the top the velocity is $0$, so $t_2 = \sqrt{\dfrac{2 \cdot 30.1}{9.81}} \approx \sqrt{6.137} \approx 2.48\,\text{s}$.
5. **Total time.** $t \approx 1.02 + 2.48 = 3.50\,\text{s}$.
6. **Speed at the ground.** $v = g\,t_2 = 9.81 \cdot 2.48 \approx 24.3\,\mathrm{m/s}$, directed downwards.
7. **We check without the time** with the equation $v^2 = v_0^2 + 2as$ from the edge to the ground. The axis still points upwards: $v_0 = +10\,\mathrm{m/s}$, $a = -g$, displacement $s = -25\,\text{m}$ (not the distance travelled: the stone goes up first). We get $10^2 + 2 \cdot (-9.81) \cdot (-25) = 590.5$, $\sqrt{590.5} \approx 24.3\,\mathrm{m/s}$. ✓

**Odgovor:** the stone hits the ground after approximately $3.5\,\text{s}$ at a speed of approximately $24\,\mathrm{m/s}$.

**Another way (once you know the quadratic equation).** With the axis upwards and the origin at the ground, the equation is $y = 25 + 10\,t - 4.905\,t^2$. At the ground $y = 0$. The positive solution of this quadratic equation is $t \approx 3.50\,\text{s}$; the negative one, $-1.46\,\text{s}$, tells us when the stone would have been at the ground if it had been flying along the same parabola even before the throw (as if it had been thrown from the ground). It has no meaning for our problem.

The stone first rises to $30.1\,\text{m}$, after $2.04\,\text{s}$ it is level with the edge of the roof again and only then does it fall towards the ground:

:::risba graf
opis: A graph of the stone's height above the ground against time. The parabola starts at 25 m (the edge of the building), reaches the top at 30.1 m after 1.02 s, returns to 25 m after 2.04 s and reaches the ground (height 0) after 3.50 s. A dashed horizontal line marks the height of the building, 25 m.
x: 0 .. 4 | 0,5 | t [s]
y: 0 .. 35 | 5 | y [m]
črta: 0; 25 -> 4; 25 | siva črtkano
f: 25 + 10*x - 4.905*x*x | modra | 0 .. 3,5
točka: 0; 25 | throw | pod desno
točka: 1,02; 30,1 | top 30.1 m | nad
točka: 2,04; 25 | 25 m again | nad desno
točka: 3,5; 0
napis: 2,3; 3 | ground after 3.50 s
:::

### Example 4: your turn – acceleration due to gravity from a slow-motion video

A phone films at $240$ frames per second. Next to a metre rule we drop a ball from a height of $1.00\,\text{m}$. From release to the ground $108$ frames pass. What acceleration due to gravity follows from this measurement?

**Podatki:** $240$ frames in $1\,\text{s}$, the fall lasts $108$ frames, $h = 1.00\,\text{m}$, $v_0 = 0$
**Iščemo:** the acceleration due to gravity $g$

:::formula
Time from the frames: $t = \dfrac{\text{number of frames}}{240\,\text{frames/s}}$; from $h = \dfrac{g t^2}{2}$ it follows that $g = \dfrac{2h}{t^2}$
:::

**Rešitev:**

1. First the time, because the equation needs it in seconds: $t = \dfrac{108}{240}\,\text{s} = 0.45\,\text{s}$.
2. We dropped the ball, so $h = \dfrac{g t^2}{2}$ holds. This time the unknown is $g$: we multiply the equation by $2$ and divide by $t^2$.
3. Put $h$ and $t$ into $g = \dfrac{2h}{t^2}$ and calculate it yourself, then check:

:::premisli
What value of $g$ do you get? Is it close to the known value?
---
$g = \dfrac{2 \cdot 1.00}{0.45^2} = \dfrac{2.00}{0.2025} \approx 9.88\,\mathrm{m/s^2}$. It differs from $9.81\,\mathrm{m/s^2}$ by less than $1\,\%$. One frame more ($109$) would give $9.70\,\mathrm{m/s^2}$, one fewer ($107$) would give $10.06\,\mathrm{m/s^2}$. So we write the measurement as $g = (9.9 \pm 0.2)\,\mathrm{m/s^2}$; the known value lies within the measurement error.
:::

## Pogoste napake

- **The acceleration at the top is zero or changes direction there.** The ball stops for a moment, so it seems that nothing acts on it; or else that the acceleration points wherever the ball is moving. This is not true. It is the velocity that changes direction; the acceleration is $g$ downwards all the time. If it were zero at the top, the body would hang in the air.
- **Mixing up signs.** A student writes $v = v_0 + g t$ for a throw upwards too and gets a velocity that increases all the time. If you point the axis upwards, $g$ in the equations must have the opposite direction to $v_0$.
- **Forgetting the factor $\tfrac{1}{2}$ or the square of the time.** Anyone who remembers only “speed times time” calculates $h = g t$ or $h = g t^2$. But during the fall the speed increases from $0$, so the average speed is only half the final one. The correct equations are $h = \dfrac{g t^2}{2}$ and $h_\text{max} = \dfrac{v_0^2}{2g}$.
- **“Heavier bodies fall faster.”** Experience with a feather and a stone seems to confirm this. Without air resistance all bodies fall with the same acceleration; the difference is caused only by the air.
- **“Twice as high, twice as long.”** Time is not proportional to height, because $h$ is proportional to $t^2$. For twice the height the time is $\sqrt{2} \approx 1.41$ times longer. Correct: $t = \sqrt{\dfrac{2h}{g}}$.

## Povzetek

- Free fall: initial velocity $0$, acceleration $g \approx 9.81\,\mathrm{m/s^2}$ downwards.
- Equations: $v = g t$, $h = \dfrac{g t^2}{2}$, $v^2 = 2 g h$.
- Vertical throw upwards (axis upwards): $v = v_0 - g t$, $y = v_0 t - \dfrac{g t^2}{2}$.
- Vertical throw downwards (axis downwards): $v = v_0 + g t$, $h = v_0 t + \dfrac{g t^2}{2}$.
- Top: $v = 0$, $t_\text{top} = \dfrac{v_0}{g}$, $h_\text{max} = \dfrac{v_0^2}{2g}$.
- The time of rise equals the time of falling back to the same height, and the velocity on return is equal in size to the initial velocity.
- The acceleration is $g$ downwards all the time, even at the top.
- On other celestial bodies $g$ is different, but the equations stay the same.

## Drugače: Na sliki

In the demonstration “Free fall on the Earth, the Moon and Mars” you drop a body on the Earth, the Moon or Mars (you can also choose Jupiter) and watch how the distances between successive positions increase.

Out of the Earth ($g \approx 9.81\,\mathrm{m/s^2}$), Mars ($3.71\,\mathrm{m/s^2}$) and the Moon ($1.62\,\mathrm{m/s^2}$), a body falls fastest on the Earth and slowest on the Moon. On Jupiter ($24.8\,\mathrm{m/s^2}$) it would fall even faster.

Predict: will the fall on the Moon take six times longer? The graph shows the depth of the fall $h = \dfrac{g\,t^2}{2}$ on all three bodies; from left to right the curves are the Earth, Mars, the Moon. The dashed line is at $10\,\text{m}$: the Earth's curve reaches it after $1.43\,\text{s}$, Mars's after $2.32\,\text{s}$, the Moon's after $3.51\,\text{s}$.

:::risba graf
opis: A graph of the depth of the fall against time for the Earth, Mars and the Moon. All three curves are parabolas from the origin; the Earth's is the steepest, the Moon's the flattest. A dashed horizontal line at 10 m crosses them at 1.43 s (Earth), 2.32 s (Mars) and 3.51 s (Moon).
x: 0 .. 4 | 0,5 | t [s]
y: 0 .. 14 | 2 | h [m]
črta: 0; 10 -> 4; 10 | siva črtkano
f: 4.905*x*x | modra | 0 .. 1,65
f: 1.855*x*x | oranžna | 0 .. 2,7
f: 0.81*x*x | zelena | 0 .. 4
točka: 1,43; 10 | Earth | nad levo | modra
točka: 2,32; 10 | Mars | nad levo | oranžna
točka: 3,51; 10 | Moon | nad levo | zelena
:::

On the Moon $g$ is approximately six times smaller than on the Earth, but the falling time is only approximately $2.5$ times longer ($3.51 : 1.43 \approx 2.45$). The reason is the square root in $t = \sqrt{\dfrac{2h}{g}}$.

## Drugače: Bolj natančno

**Deriving the equation without time.** If from $v = g t$ you find $t = v/g$ and put it into the expression for $h$, you get

$$h = \frac{g}{2}\cdot\frac{v^2}{g^2} = \frac{v^2}{2g} \quad\Rightarrow\quad v^2 = 2 g h.$$

**Why the time of rise equals the time of fall.** For a throw upwards $v = v_0 - g t$. At the top $v = 0$, so $t_\text{top} = v_0/g$. For the fall from the top $h_\text{max} = \dfrac{g t^2}{2}$, so $t = \sqrt{\dfrac{2 h_\text{max}}{g}}$. We put in $h_\text{max} = \dfrac{v_0^2}{2g}$ and get $t = \dfrac{v_0}{g}$. The times are equal, and the motion is symmetrical.

**Why all bodies fall in the same way.** (A look ahead to the chapter on forces.) By Newton's second law $F = m a$. The force of gravity is $F_g = m g$, so $a = \dfrac{m g}{m} = g$. The mass cancels. Galileo had already reached the same conclusion through experiments on an incline and by reasoning, long before Newton.

**The limits of the model.** The equations hold if air resistance is negligible and if the height is small compared with the radius of the planet (so that $g$ is approximately constant). At high speeds, or for light bodies with a large surface area (a leaf, a parachute), air resistance is essential. A skydiver falling belly-down with arms spread reaches only approximately $54\,\mathrm{m/s}$ (about $194\,\mathrm{km/h}$) and then does not accelerate any more. The diver in Example 1 reaches $14\,\mathrm{m/s}$, so there the model is good.

## Preveri se

? From the same height we drop two steel balls with masses of $100\,\text{g}$ and $1\,\text{kg}$ at the same moment. Air resistance is negligible. Which one hits the ground first?
- The heavier one, because the Earth attracts it more strongly.
~ Its weight is indeed larger, but a larger mass is also harder to accelerate. The acceleration is the same for both, $g$.
+ They land at the same time.
- The lighter one, because it is easier to accelerate.
~ A smaller weight acts on the lighter one too. The two effects cancel out, and the acceleration is $g$ for both.
> Without air resistance all bodies have the same acceleration $g$, so they take the same time to fall from the same height. Differences for a feather or a leaf are caused by the air.

? The graph shows the velocity of a ball thrown vertically upwards (axis upwards). Read the initial velocity and the time of the top from the graph (to whole numbers). How high does the ball fly?
:::risba graf
opis: A graph of velocity against time: a falling line from approximately 20 m/s at time 0 through the value 0 at time 2 s to approximately −20 m/s at time 4 s.
x: 0 .. 4,5 | 0,5 | t [s]
y: -25 .. 25 | 5 | v [m/s]
f: 19.62 - 9.81*x | modra | 0 .. 4
:::
= 20 m | 1
~ 40 | That is the area of the rectangle $20 \cdot 2$. During the rise the velocity falls towards $0$, so the height is the area of the triangle, half of that.
> The initial velocity is approximately $20\,\mathrm{m/s}$, and the line crosses the $t$ axis at $2\,\text{s}$ (the top). The height is the area of the triangle above the axis: $\dfrac{1}{2} \cdot 2 \cdot 20 = 20\,\text{m}$.

? On the $v(t)$ graph of a vertical throw the line passes through the value $0$ without a break, with the same gradient as before. What does this tell you about the ball at the top?
- Its velocity and acceleration are both $0$.
~ With zero acceleration the line would be horizontal there and the ball would hang in the air. But the gradient does not change.
- At the top the acceleration changes direction from upwards to downwards.
~ The acceleration is the gradient of the line; it is the same before and after the top, $-g$. It is the velocity that changes direction.
+ The velocity is $0$, the acceleration is $g$ downwards.
> The value on the graph is the velocity, which is zero at the top. The gradient is the acceleration, and it is $-g$ everywhere, even at the top, since the weight acts all the time.

? The ruler experiment from the introduction: the ruler falls $11\,\text{cm}$ before your friend catches it. What is your friend's reaction time? ($g = 9.81\,\mathrm{m/s^2}$)
= 0.15 s | 0.01
~ 1.5 | You did not convert centimetres into metres: $h = 0.11\,\text{m}$.
~ 0.022 | That is $\dfrac{2h}{g}$, so $t^2$. The time is the square root of this number.
> $t = \sqrt{\dfrac{2h}{g}} = \sqrt{\dfrac{2 \cdot 0.11}{9.81}} \approx 0.15\,\text{s}$.

? A phone slips out of someone's hands four times. Put the falls in order of falling time, from the shortest to the longest. ($g$: Earth $9.81$; Mars $3.71$; Moon $1.62\,\mathrm{m/s^2}$)
1. from $0.8\,\text{m}$ on the Earth
2. from $1.6\,\text{m}$ on the Earth
3. from $0.8\,\text{m}$ on Mars
4. from $0.8\,\text{m}$ on the Moon
> By $t = \sqrt{\dfrac{2h}{g}}$ the times are $0.40$; $0.57$; $0.66$ and $0.99\,\text{s}$. Twice the height makes the time only $\sqrt{2} \approx 1.41$ times longer, so a fall from $1.6\,\text{m}$ on the Earth takes less time than a fall from $0.8\,\text{m}$ on Mars.

? From the edge of a building $25\,\text{m}$ high (as in Example 3) we throw a stone vertically upwards at a speed of $10\,\mathrm{m/s}$. The axis points upwards and the origin is at the edge. What is the position $y$ of the stone after $3\,\text{s}$? ($g = 9.81\,\mathrm{m/s^2}$)
= -14.1 m | 0.2
~ 14.1 | The size is right, the sign is not. The axis points upwards and the stone is already below the edge, so its position is negative.
~ 74.1 | You added the term with $g$. With the axis upwards $a = -g$: $y = v_0 t - \dfrac{g t^2}{2}$.
> $y = 10 \cdot 3 - 4.905 \cdot 3^2 \approx 30 - 44.1 = -14.1\,\text{m}$. The stone is already $14.1\,\text{m}$ below the edge.

<<RACUN
vrednost: 0.98/0.1 | 9.8
vrednost: 9.81*3 | 29.43
vrednost: sqrt(2*0.20/9.81) | 0.20
vrednost: 5+9.81*2 | 24.62
vrednost: 5*2+4.905*2^2 | 29.62
vrednost: sqrt(2*10/9.81) | 1.43
vrednost: sqrt(2*9.81*10) | 14.0
vrednost: 14/9.81 | 1.43
vrednost: 14^2/(2*9.81) | 9.99
vrednost: 2*14/9.81 | 2.85
vrednost: 10/9.81 | 1.02
vrednost: 10^2/(2*9.81) | 5.10
vrednost: sqrt(2*30.1/9.81) | 2.48
vrednost: 1.02+2.48 | 3.50
vrednost: sqrt(10^2+2*9.81*25) | 24.3
vrednost: (10+sqrt(10^2+2*9.81*25))/9.81 | 3.50
vrednost: 108/240 | 0.45
vrednost: 2*1.00/0.45^2 | 9.88
vrednost: sqrt(2*10/3.71) | 2.32
vrednost: sqrt(2*10/1.62) | 3.51
vrednost: 2*20/2 | 20
vrednost: sqrt(2*0.11/9.81) | 0.15
vrednost: sqrt(2*0.8/9.81) | 0.40
vrednost: sqrt(2*1.6/9.81) | 0.57
vrednost: sqrt(2*0.8/3.71) | 0.66
vrednost: sqrt(2*0.8/1.62) | 0.99
vrednost: 10*3-4.905*3^2 | -14.1
>>

:::simboli
g | acceleration due to gravity | | m/s^2 | approximately 9.81 m/s²
v | velocity | v = v_0 - g\,t | m/s | in free fall $v = g\,t$
v_0 | initial velocity | | m/s | in free fall v₀ = 0
t | time | | s
a | acceleration | | m/s^2 | with the axis downwards $a = g$, with the axis upwards $a = -g$
s | displacement (equal to the distance for motion in one direction) | | m | in Example 3 from the edge of the building to the ground
h | height of the fall (depth below the release point) | h = \dfrac{g t^2}{2} | m | holds for $v_0 = 0$; in Example 3 the fall from the top to the ground
y | height (position on the vertical axis) | y = v_0\,t - \frac{g\,t^2}{2} | m | for a throw the y axis points upwards
y_0 | initial height | | m
t_1 | time of rise to the top (Example 3) | t_1 = \dfrac{v_0}{g} | s
t_2 | time of fall from the top to the ground (Example 3) | t_2 = \sqrt{\dfrac{2h}{g}} | s
t_{\text{top}} | time of rise to the top | t_\text{top} = \dfrac{v_0}{g} | s | the whole flight takes $2\,t_\text{top}$
h_{\text{max}} | maximum height | h_\text{max} = \dfrac{v_0^2}{2g} | m
m | mass | | kg
F | force | F = m\,a | N
F_g | force of gravity | F_g = m\,g | N
:::
