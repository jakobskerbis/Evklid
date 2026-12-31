---
izvirnik: 80ecceebdec2
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The technical data of a compact electric car (VW ID.3 Pro Performance, 150 kW) say: from $0$ to $100\,\mathrm{km/h}$ in $7.3\,\mathrm{s}$. How much road does it need for this? A quick calculation with a familiar formula: $100\,\mathrm{km/h}$ is about $27.8\,\mathrm{m/s}$, times $7.3\,\mathrm{s}$ gives about $200\,\mathrm{m}$. In reality it covers only about half of that. Where is the mistake? A hint: the car reached $27.8\,\mathrm{m/s}$ only at the very end.

When the velocity changes, you need a new quantity: **acceleration**. It tells you how quickly the velocity changes. Your phone measures it all the time: the acceleration sensor in it counts your steps and turns the picture when you rotate the phone.

The simplest case is **uniformly accelerated motion**: the velocity changes by the same amount in every second. This is approximately how cars, trains and electric scooters pull away, how vehicles brake and how bodies fall. With the equations of this lesson you can calculate velocity, position and braking distance in advance.

## Razlaga

**Two on the track.** Ana takes off from the blocks at the starting gun. At the same moment Bor passes her on a bicycle, riding all the time at $4\,\mathrm{m/s}$. The coach marks where each of them is at every full second. Bor's positions:

:::risba premica
opis: Bor's positions on the track at times 0, 1, 2, 3 and 4 seconds: 0, 4, 8, 12 and 16 metres. All four jumps are equally long, 4 metres each.
od: 0
do: 16
oznake: 4
točka: 0
točka: 4
točka: 8
točka: 12
točka: 16
skok: 0 -> 4 | 4 m
skok: 4 -> 8 | 4 m
skok: 8 -> 12 | 4 m
skok: 12 -> 16 | 4 m
podnapis: Bor: position in metres at 0, 1, 2, 3 and 4 s; the same jump every second
:::

Ana's positions at the same times:

:::risba premica
opis: Ana's positions on the track at times 0, 1, 2, 3 and 4 seconds: 0, 1, 4, 9 and 16 metres. The jumps get longer and longer: 1, 3, 5 and 7 metres.
od: 0
do: 16
oznake: ne
oznaka: 0 | 0
oznaka: 1 | 1
oznaka: 4 | 4
oznaka: 9 | 9
oznaka: 16 | 16
točka: 0
točka: 1
točka: 4
točka: 9
točka: 16
skok: 0 -> 1 | 1 m
skok: 1 -> 4 | 3 m
skok: 4 -> 9 | 5 m
skok: 9 -> 16 | 7 m
podnapis: Ana: position in metres at 0, 1, 2, 3 and 4 s; a longer jump every second
:::

Bor's jumps are equal; this is uniform motion, which you already know. Ana's jumps grow. The coach also measured her velocity:

| $t\,[\mathrm{s}]$ | $v\,[\mathrm{m/s}]$ | distance in that second [m] | total distance [m] |
|---|---|---|---|
| $0$ | $0$ | – | $0$ |
| $1$ | $2$ | $1$ | $1$ |
| $2$ | $4$ | $3$ | $4$ |
| $3$ | $6$ | $5$ | $9$ |
| $4$ | $8$ | $7$ | $16$ |

The second column grows by the same amount every time, by $2\,\mathrm{m/s}$. So with Ana it is not the velocity that is constant but the way it changes. The total distances are $1$, $4$, $9$, $16$, the squares of the times.

Let us draw the velocity of both against time. Bor's graph is a horizontal line, Ana's a sloping one:

:::risba graf
opis: A graph of velocity against time. Bor's velocity is a dashed horizontal line at 4 m/s. Ana's velocity is a line from the origin to 8 m/s at 4 s. Under Ana's line, from 0 to 3 s, a triangle with base 3 s and height 6 m/s is shaded; vertical lines at 1 s and 2 s divide it into three strips with areas 1 m, 3 m and 5 m. The total area is 9 m, which is Ana's distance in the first three seconds.
x: 0 .. 4 | 1 | t [s]
y: 0 .. 8 | 2 | v [m/s]
lik: 0; 0 -> 3; 0 -> 3; 6 | zelena
črta: 0; 4 -> 4; 4 | siva črtkano
f: 2*x | modra | 0 .. 4
črta: 1; 0 -> 1; 2 | zelena
črta: 2; 0 -> 2; 4 | zelena
napis: 0,72; 0,35 | 1 m | sredina
napis: 1,5; 1,1 | 3 m | sredina
napis: 2,5; 1,8 | 5 m | sredina
podnapis: Strips under Ana's line: 1 m + 3 m + 5 m = 9 m
napis: 0,5; 4,6 | Bor | sredina
napis: 3,3; 7,4 | Ana | sredina
:::

In uniform motion the distance is the area under the graph $v(t)$. For Bor this is a rectangle: in $3\,\mathrm{s}$ he covers $3 \cdot 4 = 12\,\mathrm{m}$. The same is true for Ana. In a very short time the velocity hardly changes, so a narrow strip under the line is almost a rectangle $v \cdot \Delta t$, that is, the distance in that time. The narrower the strips, the more accurately this holds, and all of them together fill the shape under the line. The picture shows three wide strips, one for each second: their areas are $1$, $3$ and $5\,\mathrm{m}$, exactly the column “distance in that second”. Together they make a triangle: $\dfrac{3\,\mathrm{s} \cdot 6\,\mathrm{m/s}}{2} = 9\,\mathrm{m}$, exactly as in the table.

:::premisli
Predict from the picture: when is Ana as fast as Bor, and when does she catch up with him? Is it the same moment?
---
It is not. They are equally fast at $2\,\mathrm{s}$, where the graphs cross. At that moment Ana is still behind: her triangle measures $4\,\mathrm{m}$, Bor's rectangle $8\,\mathrm{m}$. She catches up with him when the areas are equal, at $4\,\mathrm{s}$: $\dfrac{4 \cdot 8}{2} = 16\,\mathrm{m}$ and $4 \cdot 4 = 16\,\mathrm{m}$.
:::

From the table and the picture we now put together the equations.

**1. Acceleration.** The acceleration $a$ tells you by how much the velocity changes in one second:

$$a = \frac{\Delta v}{\Delta t} = \frac{v - v_0}{t}$$

The unit is $\mathrm{m/s^2}$. Ana's acceleration is $2\,\mathrm{m/s^2}$: her velocity increases by $2\,\mathrm{m/s}$ every second. On the graph $v(t)$ the acceleration is the gradient of the line.

**2. Uniformly accelerated motion** is motion along a straight line with **constant acceleration**. If the acceleration has the opposite direction to the velocity, the body brakes (the velocity decreases). In calculations we then write a negative acceleration. Its magnitude is also called the deceleration.

**3. The equation for velocity.** From the definition of acceleration we get:

$$v = v_0 + a\,t$$

where $v_0$ is the initial velocity (at $t = 0$). At the start the body has $v_0$, and then every second it gains another $a$.

**4. The equation for the distance covered.** If the body has an initial velocity, the shape under the graph $v(t)$ is made up of two parts. In the picture $v_0 = 2\,\mathrm{m/s}$, $a = 2\,\mathrm{m/s^2}$ and $t = 3\,\mathrm{s}$:

:::risba graf
opis: A graph of velocity against time for a body with an initial velocity. In the app the initial velocity, the acceleration and the time are changed with sliders; the values chosen are v₀ = {v} m/s, a = {a} m/s² and t = {t} s. The shape under the line up to time t is made up of a lower rectangle with sides t and v₀, area {v*t} m, and a triangle above it with base t and height a times t, area {a*t*t/2} m. The total distance is {v*t + a*t*t/2} m. A dashed horizontal line from 0 to t shows the average velocity {v + a*t/2} m/s.
x: 0 .. 5 | 1 | t [s]
y: 0 .. 20 | 4 | v [m/s]
drsnik: v | 0 .. 4 | 1 | 2 | initial velocity v₀ (m/s)
drsnik: a | 0 .. 3 | 0,5 | 2 | acceleration a (m/s²)
drsnik: t | 1 .. 4 | 1 | 3 | time t (s)
pravokotnik: 0; 0 .. t; v | siva
lik: 0; v -> t; v -> t; v + a*t | zelena
f: v + a*x | modra | 0 .. 4
črta: 0; v + a*t/2 -> t; v + a*t/2 | oranžna črtkano
napis: 1,8; 19 | rectangle below: {v*t} m | sredina
napis: 1,8; 17,3 | triangle above: {a*t*t/2} m | sredina
napis: 1,8; 15,6 | average: {v + a*t/2} m/s | sredina
podnapis: Distance = rectangle {v*t} m + triangle {a*t*t/2} m = {v*t + a*t*t/2} m; dashed: average velocity
:::

The rectangle is the distance the body would cover at the constant velocity $v_0$: $2 \cdot 3 = 6\,\mathrm{m}$. The triangle is the addition due to accelerating. Its base is $t$ and its height the velocity gained $a\,t$, so its area is $\dfrac{t \cdot a\,t}{2} = \dfrac{a\,t^2}{2}$, here $\dfrac{3 \cdot 6}{2} = 9\,\mathrm{m}$. In total $15\,\mathrm{m}$. In general:

$$s = v_0\,t + \frac{a\,t^2}{2}$$

In the app, move the sliders below the picture. Increase $v_0$: only the rectangle grows. Increase $a$: the line becomes steeper and only the triangle grows. At $v_0 = 0$ the rectangle disappears and $s = \dfrac{a t^2}{2}$ remains, as with Ana.

The average velocity tells the same story. Because the velocity increases uniformly, $\bar v = \dfrac{v_0 + v}{2}$ and $s = \bar v \cdot t$. In the picture $\bar v$ is the dashed line at $5\,\mathrm{m/s}$. The rectangle under it, $5 \cdot 3 = 15\,\mathrm{m}$, has the same area as the shape under the line: the top of the triangle above the dashed line exactly fills the gap below it at the start. Now we can solve the puzzle from the introduction: the average velocity is half of the final one, so at constant acceleration $s \approx \dfrac{27.8 \cdot 7.3}{2} \approx 101\,\mathrm{m}$. The acceleration of the car is $\dfrac{27.8}{7.3} \approx 3.8\,\mathrm{m/s^2}$. A real car accelerates harder at the start, so it covers somewhat more; $101\,\mathrm{m}$ is an estimate.

**5. The equation without time.** The distance is the average velocity times the time, and from the equation for velocity we express the time as $t = \dfrac{v - v_0}{a}$. So $s = \dfrac{v_0 + v}{2} \cdot \dfrac{v - v_0}{a}$. The product of the sum and the difference gives $v^2 - v_0^2$, so:

$$v^2 = v_0^2 + 2\,a\,s$$

It is useful when the time is not given or not asked for. In stopping, $v = 0$, so the braking distance is $s = \dfrac{v_0^2}{2|a|}$: twice the velocity, four times the braking distance.

**6. Graphs of motion.** Let us place the new motion next to the old one:

| | uniform | uniformly accelerated |
|---|---|---|
| constant quantity | velocity $v$ | acceleration $a$ |
| graph $v(t)$ | horizontal line | sloping line |
| shape under $v(t)$ | rectangle | rectangle + triangle |
| graph $s(t)$ | line | parabola |

In uniformly accelerated motion the graph $a(t)$ is a horizontal line; the area under it, $a\,t$, is the change in velocity. The graph $s(t)$ is a parabola: a curve which for $a > 0$ and $v_0 \ge 0$ gets steeper and steeper (the graph of a quadratic relationship). The picture shows Ana's distance $s = t^2$ and, dashed, Bor's distance $s = 4t$:

:::risba graf
opis: A graph of distance against time. Bor's distance is a dashed line s = 4t. Ana's distance is a parabola s = a t²/2; in the app the acceleration a and the time t are changed with two sliders, the values chosen are a = {a} m/s² and t = {t} s. A point is marked on the parabola at time {t} s and distance {a*t*t/2} m, and a short tangent passes through it. The gradient of the tangent is the instantaneous velocity {a*t} m/s.
x: 0 .. 8 | 1 | t [s]
y: 0 .. 40 | 5 | s [m]
drsnik: a | 1 .. 3 | 0,5 | 2 | acceleration a (m/s²)
drsnik: t | 1 .. 4 | 1 | 2 | time t (s)
črta: 0; 0 -> 8; 32 | siva črtkano
f: a*x*x/2 | modra | 0 .. 8
črta: t - 0,5; a*t*t/2 - a*t/2 -> t + 1; a*t*t/2 + a*t | oranžna debelo
točka: t; a*t*t/2 | | desno | oranžna
napis: 1,9; 37 | Ana (solid) | sredina
napis: 1,9; 33 | Bor (dashed) | sredina
napis: 1,9; 29 | tangent (thick) | sredina
podnapis: Ana at a = {a} m/s² and t = {t} s: distance {a*t*t/2} m, velocity {a*t} m/s
:::

The short thick line segment is a tangent: a line that only touches the curve at this point and is equally steep there. In a very short time around this point the motion is almost uniform, so the gradient of the tangent is the instantaneous velocity. At $t = 2\,\mathrm{s}$ it is parallel to Bor's line: at that moment Ana is as fast as Bor, $4\,\mathrm{m/s}$, but she is still $4\,\mathrm{m}$ behind him ($4\,\mathrm{m}$ against $8\,\mathrm{m}$). In the app, move the time to $4\,\mathrm{s}$ and watch how the tangent becomes steeper. At $4\,\mathrm{s}$ the graphs cross: Ana catches up with Bor at $16\,\mathrm{m}$ and is then twice as fast as he is. Then change the acceleration: with a larger one the parabola is steeper and the intersection comes earlier, while at $1\,\mathrm{m/s^2}$ Ana catches up with Bor only at $8\,\mathrm{s}$.

:::premisli
Ana runs from rest with constant acceleration. How many times longer a distance does she cover if she runs for twice as long? Why not twice?
---
Four times. In twice the time the final velocity is also twice as large, so the triangle under $v(t)$ has a base twice as long and a height twice as large. In the formula $s = \dfrac{a t^2}{2}$ this shows up as the square of the time.
:::

In the simulation below, “Uniformly accelerated motion”, set $v_0 = 10\,\mathrm{m/s}$ and $a = -2.5\,\mathrm{m/s^2}$. Predict: after how many seconds does the vehicle stop? Press “Drive” and choose the graph $v(t)$ (the distance graph is labelled $x(t)$ in the simulation): the line falls and reaches zero at $10 : 2.5 = 4\,\mathrm{s}$. The dots on the road (the position every second) get closer and closer together: $8.75\,\mathrm{m}$; $6.25\,\mathrm{m}$; $3.75\,\mathrm{m}$; $1.25\,\mathrm{m}$ (the sentence below the simulation saying that the dots get further and further apart holds only when accelerating). Press “Stop” when the readout above the road is at $t = 4.0\,\mathrm{s}$: the velocity is then approximately $0$, and the vehicle is standing still. If you let it run on, it drives in reverse, because the acceleration stays the same.

**7. How to solve problems.** Write down what is given ($v_0$, $v$, $a$, $t$, $s$) and what you are looking for, and choose the equation that contains exactly these quantities. Convert the units to $\mathrm{m}$ and $\mathrm{s}$ (e.g. divide $\mathrm{km/h}$ by $3.6$).

## Rešeni primeri

### Example 1: an electric scooter pulls away

An electric scooter pulls away from rest and accelerates at $1.5\,\mathrm{m/s^2}$. What are its velocity and the distance covered after $4.0\,\mathrm{s}$?

**Podatki:** $v_0 = 0$, $a = 1.5\,\mathrm{m/s^2}$, $t = 4.0\,\mathrm{s}$
**Iščemo:** the velocity $v$ and the distance $s$ after $4.0\,\mathrm{s}$

:::formula
$v = v_0 + a\,t$, $s = v_0\,t + \dfrac{a\,t^2}{2}$
:::

**Rešitev:**

1. Velocity: $v = v_0 + at = 0 + 1.5 \cdot 4.0 = 6.0\,\mathrm{m/s}$. Every second it gains $1.5\,\mathrm{m/s}$, and it does so four times.
2. Distance (since $v_0 = 0$, only the triangle remains): $s = \dfrac{a t^2}{2} = \dfrac{1.5 \cdot 16}{2} = 12\,\mathrm{m}$.
3. Check with the average velocity: $\bar v = \dfrac{0 + 6.0}{2} = 3.0\,\mathrm{m/s}$, $s = 3.0 \cdot 4.0 = 12\,\mathrm{m}$. ✓
4. Answer: after $4.0\,\mathrm{s}$ the scooter has a velocity of $6.0\,\mathrm{m/s}$ (that is $21.6\,\mathrm{km/h}$) and has covered $12\,\mathrm{m}$.

### Example 2: braking

A cyclist rides at a velocity of $36\,\mathrm{km/h}$ and brakes uniformly until coming to a stop after $4.0\,\mathrm{s}$. What is the acceleration and what is the braking distance?

**Podatki:** $v_0 = 36\,\mathrm{km/h}$, $v = 0$ (comes to a stop), $t = 4.0\,\mathrm{s}$
**Iščemo:** the acceleration $a$ and the braking distance $s$

:::formula
$a = \dfrac{v - v_0}{t}$, $s = v_0\,t + \dfrac{a\,t^2}{2}$ (first we convert the velocity from $\mathrm{km/h}$ to $\mathrm{m/s}$: we divide by $3.6$)
:::

**Rešitev:**

1. Conversion: $36\,\mathrm{km/h} = 36 : 3.6 = 10\,\mathrm{m/s}$. So $v_0 = 10\,\mathrm{m/s}$, $v = 0$, $t = 4.0\,\mathrm{s}$.
2. Acceleration: $a = \dfrac{v - v_0}{t} = \dfrac{0 - 10}{4.0} = -2.5\,\mathrm{m/s^2}$. The sign is negative because the cyclist is braking.
3. Distance: $s = v_0 t + \dfrac{a t^2}{2} = 10 \cdot 4.0 + \dfrac{(-2.5)\cdot 16}{2} = 40 - 20 = 20\,\mathrm{m}$.
4. Check on the graph $v(t)$ below: the line falls from $10\,\mathrm{m/s}$ to $0$ in $4.0\,\mathrm{s}$, and its gradient is the acceleration $-2.5\,\mathrm{m/s^2}$. The area of the triangle under it is the distance: $\dfrac{4.0 \cdot 10}{2} = 20\,\mathrm{m}$. ✓

5. Answer: the acceleration is $-2.5\,\mathrm{m/s^2}$ (the cyclist is braking), and the braking distance is $20\,\mathrm{m}$.

:::risba graf
opis: A graph of the cyclist's velocity against time. The line falls from 10 m/s at time 0 to 0 m/s at 4 s. The triangle under it is shaded; its area of 20 m is the braking distance.
x: 0 .. 5 | 1 | t [s]
y: 0 .. 12 | 2 | v [m/s]
lik: 0; 0 -> 0; 10 -> 4; 0 | zelena
črta: 0; 10 -> 4; 0 | modra debelo
napis: 1,2; 2,6 | 20 m | sredina
:::

### Example 3: braking distance from a test

In a test by the German automobile club ADAC, the VW ID.3 GTX, the more powerful brother of the car from the introduction, stopped in $35.2\,\mathrm{m}$ under full braking from $100\,\mathrm{km/h}$ (average of ten braking runs). Assume that the acceleration was constant. What was it and how long did the braking take?

**Podatki:** $v_0 = 100\,\mathrm{km/h} \approx 27.8\,\mathrm{m/s}$, $v = 0$ (comes to a stop), $s = 35.2\,\mathrm{m}$
**Iščemo:** the acceleration $a$ and the braking time $t$

:::formula
The equation without time $v^2 = v_0^2 + 2\,a\,s$, then $t = \dfrac{v - v_0}{a}$
:::

**Rešitev:**

1. We do not know the time, so we choose the equation without $t$.
2. Since $v = 0$, from $0 = v_0^2 + 2as$ we get: $a = -\dfrac{v_0^2}{2s} = -\dfrac{27.8^2}{2 \cdot 35.2} \approx -11.0\,\mathrm{m/s^2}$. The sign is negative because the car is braking.
3. The time from the equation for velocity: $t = \dfrac{v - v_0}{a} = \dfrac{0 - 27.8}{-11.0} \approx 2.53\,\mathrm{s}$.
4. Check with the average velocity: $s = \dfrac{v_0 + v}{2}\, t = 13.9 \cdot 2.53 \approx 35.2\,\mathrm{m}$. ✓
5. Answer: the acceleration is $-11.0\,\mathrm{m/s^2}$ and the braking takes about $2.5\,\mathrm{s}$. So the car brakes almost three times harder than it accelerates ($3.8\,\mathrm{m/s^2}$).

### Example 4: your turn – blood during a heartbeat

During a heartbeat the blood in the main artery (the aorta) accelerates from rest to $1.0\,\mathrm{m/s}$ in $0.10\,\mathrm{s}$ (a rounded typical measurement with Doppler ultrasound in a healthy adult). Assume that the acceleration is constant; so you will calculate the average acceleration. What is it and how far does the blood move in this time? The car from the introduction reached $27.8\,\mathrm{m/s}$ with an acceleration of $3.8\,\mathrm{m/s^2}$. Predict before you calculate: which accelerates harder?

**Podatki:** $v_0 = 0$, $v = 1.0\,\mathrm{m/s}$, $t = 0.10\,\mathrm{s}$; acceleration of the car $3.8\,\mathrm{m/s^2}$
**Iščemo:** the acceleration of the blood $a$, a comparison with the car and the distance $s$

:::formula
$a = \dfrac{v - v_0}{t}$, then $s = \dfrac{a\,t^2}{2}$ (since $v_0 = 0$)
:::

**Rešitev:**

1. Acceleration: $a = \dfrac{1.0 - 0}{0.10} = 10\,\mathrm{m/s^2}$. This is more than twice as much as for the car ($3.8\,\mathrm{m/s^2}$), even though the blood is much slower.
2. Since the blood starts from rest, the term $v_0 t$ drops out; what remains is $s = \dfrac{a t^2}{2}$.
3. Substitute and calculate it yourself, then check:

:::premisli
What is $s = \dfrac{10 \cdot 0.10^2}{2}$ and how much is this in centimetres?
---
$s = 0.050\,\mathrm{m} = 5.0\,\mathrm{cm}$. The acceleration is large but lasts for such a short time that the blood gets only a few centimetres. Check with the average velocity: $0.50\,\mathrm{m/s} \cdot 0.10\,\mathrm{s} = 0.050\,\mathrm{m}$.
:::

## Pogoste napake

- **A large acceleration means a large velocity.** Wrong: “The blood accelerates at $10\,\mathrm{m/s^2}$, so it flows at $10\,\mathrm{m/s}$.” Acceleration tells you how much the velocity changes per second, not how large it is. Correction: you get the final velocity from $v = v_0 + a t$; for a short $t$ it can be small.
- **Distance as final velocity times time.** Wrong: “The car reaches $27.8\,\mathrm{m/s}$ in $7.3\,\mathrm{s}$, so it covers about $200\,\mathrm{m}$.” It has the final velocity only at the last instant. The same mistake is $s = a t^2$ without the half. Correction: multiply by the average velocity $\dfrac{v_0 + v}{2}$; the half comes from the area of the triangle under $v(t)$.
- **Forgotten sign of the acceleration.** Wrong: in braking you substitute $a = +2.5\,\mathrm{m/s^2}$. From $v = v_0 + at$ the velocity then increases, even though the cyclist is braking. Correction: if you take the direction of travel as positive, $a$ is negative in braking.
- **Distance grows in proportion to time.** Wrong: “Twice the time, twice the distance”, as in uniform motion. Here the velocity increases along the way, so for $v_0 = 0$ the distance grows with the square of the time. Correction: from rest, twice the time means four times the distance.
- **Misreading the graph.** Wrong: “On Ana's graph $v(t)$ I read $6$ at $3\,\mathrm{s}$, so the acceleration is $6\,\mathrm{m/s^2}$.” The value read off is the velocity; the acceleration is the gradient of the line, $2\,\mathrm{m/s^2}$. The distance is the area under $v(t)$, not under $s(t)$. Correction: first read which quantity is on the vertical axis.

## Povzetek

- Uniformly accelerated motion has a constant acceleration $a = \dfrac{\Delta v}{\Delta t}$, unit $\mathrm{m/s^2}$.
- Velocity: $v = v_0 + at$.
- Distance: $s = v_0 t + \dfrac{a t^2}{2}$; for $v_0 = 0$ it is $s = \dfrac{a t^2}{2}$.
- Without time: $v^2 = v_0^2 + 2as$.
- The graph $a(t)$ is a horizontal line, $v(t)$ is a line with gradient $a$, $s(t)$ is a parabola.
- The area under the graph $v(t)$ is the distance covered: the rectangle $v_0 t$ and the triangle $\dfrac{a t^2}{2}$.
- In braking the acceleration is negative; the braking distance grows with the square of the initial velocity.

## Drugače: Na sliki

Braking is a falling line on the graph $v(t)$. The braking distance is the triangle under it. The picture shows two vehicles braking with the same acceleration $-2.5\,\mathrm{m/s^2}$: the first from $10\,\mathrm{m/s}$ (dashed), the second from $20\,\mathrm{m/s}$.

:::risba graf
opis: A graph of velocity against time for braking with an acceleration of −2.5 m/s². The dashed line falls from 10 m/s to zero in 4 s; the triangle under it has an area of 20 m. The second line falls from an initial velocity that is set with a slider in the app; the value chosen is {v} m/s. It falls to zero in {2*v/5} s, and the shaded triangle under it has an area of {v*v/5} m, which is the braking distance.
x: 0 .. 8 | 1 | t [s]
y: 0 .. 20 | 5 | v [m/s]
drsnik: v | 5 .. 20 | 2,5 | 20 | initial velocity v₀ (m/s)
lik: 0; 0 -> 0; v -> 2*v/5; 0 | zelena
črta: 0; v -> 2*v/5; 0 | modra debelo
črta: 0; 10 -> 4; 0 | siva črtkano
napis: 5,5; 18 | solid line: {v*v/5} m | sredina
napis: 5,5; 15,5 | dashed line: 20 m | sredina
podnapis: Braking distance at v₀ = {v} m/s: {v*v/5} m; at 10 m/s (dashed): 20 m
:::

The lines are parallel because the acceleration is the same. The vehicle with twice the velocity brakes for twice as long ($8\,\mathrm{s}$ instead of $4\,\mathrm{s}$). Its triangle is twice as wide and twice as high, so it has four times the area: $\dfrac{8 \cdot 20}{2} = 80\,\mathrm{m}$ against $\dfrac{4 \cdot 10}{2} = 20\,\mathrm{m}$.

In the app, reduce the initial velocity with the slider. At $15\,\mathrm{m/s}$ the braking distance is $45\,\mathrm{m}$, at $5\,\mathrm{m/s}$ only $5\,\mathrm{m}$. Notice that the distance shrinks much faster than the velocity.

## Drugače: Iz vsakdanjega življenja

Velocity and acceleration are like **a child's height** and **how much the child grows in a year**. A baby is small but grows very fast; an adult is tall but no longer grows. Being tall does not mean growing fast, and vice versa. In this comparison the blood in the aorta is a baby: small velocity, large acceleration. A car at a steady $130\,\mathrm{km/h}$ on the motorway is an adult: large velocity, zero acceleration.

Braking is the same phenomenon in the opposite direction. In the braking distance $s = \dfrac{v_0^2}{2|a|}$ the initial velocity appears squared. The car from Example 3 needed $35.2\,\mathrm{m}$ from $100\,\mathrm{km/h}$. From $50\,\mathrm{km/h}$, with the same deceleration, it would need only a quarter of that, $8.8\,\mathrm{m}$. On top of this comes the reaction distance: until the driver presses the brake, the car moves uniformly, $s = v \cdot t$. That is why the safety distance is so important at a higher velocity.

Falling is also uniformly accelerated. A body that you drop accelerates at about $9.8\,\mathrm{m/s^2}$: after $1\,\mathrm{s}$ it has about $10\,\mathrm{m/s}$ and has fallen about $5\,\mathrm{m}$. More in the lesson on free fall.

## Drugače: Bolj natančno

The equation $s = v_0 t + \dfrac{a t^2}{2}$ actually gives the **displacement**, that is, the change in position, not necessarily the distance covered. The difference shows when the body stops and turns back.

The vehicle from the simulation has $v_0 = 10\,\mathrm{m/s}$ and $a = -2.5\,\mathrm{m/s^2}$. After $6\,\mathrm{s}$ the equation gives

$$s = 10 \cdot 6 + \frac{(-2.5) \cdot 36}{2} = 60 - 45 = 15\,\mathrm{m}$$

So the vehicle is $15\,\mathrm{m}$ ahead of its starting point. But it has covered more. Before stopping at $4\,\mathrm{s}$ it travelled $20\,\mathrm{m}$ forwards. In the next $2\,\mathrm{s}$ it travelled backwards from rest: $\dfrac{2.5 \cdot 2^2}{2} = 5\,\mathrm{m}$. The displacement is $20 - 5 = 15\,\mathrm{m}$, while the distance covered is $20 + 5 = 25\,\mathrm{m}$.

On the graph $v(t)$ this second part lies below the time axis; its area is subtracted for the displacement. As long as the direction of motion does not reverse, displacement and distance are the same.

## Preveri se

? A body starts from rest with an acceleration of $4\,\mathrm{m/s^2}$. Which sequence shows its total distance after $1\,\mathrm{s}$, $2\,\mathrm{s}$ and $3\,\mathrm{s}$?
+ $2\,\mathrm{m}$, $8\,\mathrm{m}$, $18\,\mathrm{m}$
- $4\,\mathrm{m}$, $8\,\mathrm{m}$, $12\,\mathrm{m}$
~ These are the values of $a t$, that is, velocities in $\mathrm{m/s}$. This is how the distance would grow at a constant velocity.
- $4\,\mathrm{m}$, $16\,\mathrm{m}$, $36\,\mathrm{m}$
~ This is $a t^2$ without the half. The half comes from the area of the triangle under $v(t)$.
- $2\,\mathrm{m}$, $4\,\mathrm{m}$, $6\,\mathrm{m}$
~ The first value is correct, but the distance does not grow in proportion to time; it grows with the square of the time.
> $s = \dfrac{a t^2}{2} = 2t^2$: we get $2\,\mathrm{m}$, $8\,\mathrm{m}$ and $18\,\mathrm{m}$. The jumps between the values grow because the body gets faster and faster.

? Car A travels along the motorway at a steady $30\,\mathrm{m/s}$. Car B has just pulled away: it has only $2\,\mathrm{m/s}$, but it gets faster every second. Which has the larger acceleration and why?
- Car A, because its velocity is much larger.
~ A large velocity is not a large acceleration. The velocity of car A does not change, so its acceleration is zero.
+ Car B, because only its velocity is changing.
- Both the same, because both are driving forwards along a straight road.
~ The direction of travel does not determine the acceleration. What matters is whether the velocity changes.
- Car A, because it covers more distance every second.
~ The distance in one second is the velocity. Acceleration tells you by how much the velocity changes per second.
> Acceleration $a = \dfrac{\Delta v}{\Delta t}$ measures the change in velocity. For car A $\Delta v = 0$, so $a = 0$, even though it is fast.

? Read from the graph $v(t)$: what distance does the body cover in the first $4\,\mathrm{s}$?
:::risba graf
opis: A graph of velocity against time. The line goes from 2 m/s at time 0 to 10 m/s at 4 s.
x: 0 .. 4 | 1 | t [s]
y: 0 .. 10 | 2 | v [m/s]
f: 2 + 2*x | modra | 0 .. 4
točka: 0; 2
točka: 4; 10
:::
= 24 m | 0.5
~ 40 | This is the final velocity times the time, $10 \cdot 4$. The body has $10\,\mathrm{m/s}$ only at the end; the distance is the area under the line.
~ 16 | This is only the triangle $\dfrac{4 \cdot 8}{2}$. The rectangle below it is missing, $2 \cdot 4 = 8\,\mathrm{m}$.
~ 8 | This is only the rectangle $v_0 t$. Add the triangle above it, $16\,\mathrm{m}$.
~ 2 | This is the gradient of the line, that is, the acceleration in $\mathrm{m/s^2}$, not the distance.
> The area under the line: the rectangle $2 \cdot 4 = 8\,\mathrm{m}$ and the triangle $\dfrac{4 \cdot 8}{2} = 16\,\mathrm{m}$, in total $24\,\mathrm{m}$. The average velocity gives the same: $6 \cdot 4 = 24\,\mathrm{m}$.

? The graph shows the distance of a body that starts from rest. Read from the graph $s(t)$: what distance does the body cover in the third second, that is, between $2\,\mathrm{s}$ and $3\,\mathrm{s}$?
:::risba graf
opis: A graph of distance against time from 0 to 4 s. The curve starts at the origin and gets steeper and steeper: at 1 s the distance is 1 m, at 2 s 4 m, at 3 s 9 m and at 4 s 16 m.
x: 0 .. 4 | 1 | t [s]
y: 0 .. 16 | 2 | s [m]
f: x*x | modra | 0 .. 4
:::
= 5 m | 0.3
~ 9 | This is the total distance from the start to $3\,\mathrm{s}$. Subtract the distance the body covered up to $2\,\mathrm{s}$.
~ 3 | This is the distance in the second second, between $1\,\mathrm{s}$ and $2\,\mathrm{s}$. The third second lasts from $2\,\mathrm{s}$ to $3\,\mathrm{s}$.
~ 4 | This is the distance up to $2\,\mathrm{s}$. Also read the distance at $3\,\mathrm{s}$ and calculate the difference.
> At $2\,\mathrm{s}$ we read $4\,\mathrm{m}$, and at $3\,\mathrm{s}$ we read $9\,\mathrm{m}$. In the third second the body covers $9 - 4 = 5\,\mathrm{m}$, more than in the second one ($3\,\mathrm{m}$), because it is faster.

? A car travels at $20\,\mathrm{m/s}$ and starts to brake uniformly. After $3\,\mathrm{s}$ it still has $8\,\mathrm{m/s}$. What is its acceleration if the positive direction is the direction of travel?
= -4 m/s² | 0.05
~ 4 | The size is correct, the sign is not. The velocity is decreasing, so the acceleration is negative.
~ -12 | This is the change in velocity $8 - 20$ in $\mathrm{m/s}$. You still have to divide it by the time.
~ 2.7 | You divided the final velocity by the time. The numerator must be the change in velocity $v - v_0$.
> $a = \dfrac{v - v_0}{t} = \dfrac{8 - 20}{3} = -4\,\mathrm{m/s^2}$. Check: $v = 20 + (-4) \cdot 3 = 8\,\mathrm{m/s}$.

? Four cars brake uniformly to a stop. Order them by braking distance, from the shortest to the longest.
1. $v_0 = 10\,\mathrm{m/s}$, $a = -5\,\mathrm{m/s^2}$
2. $v_0 = 10\,\mathrm{m/s}$, $a = -2.5\,\mathrm{m/s^2}$
3. $v_0 = 20\,\mathrm{m/s}$, $a = -5\,\mathrm{m/s^2}$
4. $v_0 = 20\,\mathrm{m/s}$, $a = -2.5\,\mathrm{m/s^2}$
> From $v^2 = v_0^2 + 2as$ with $v = 0$ we get $s = \dfrac{v_0^2}{2|a|}$: the distances are $10\,\mathrm{m}$, $20\,\mathrm{m}$, $40\,\mathrm{m}$ and $80\,\mathrm{m}$. Half the deceleration doubles the distance, while twice the velocity makes it four times as long; so doubling the velocity counts for more.

:::simboli
a | acceleration | a = \dfrac{v - v_0}{t} | m/s^2
v | velocity at time t | v = v_0 + a\,t | m/s
v_0 | initial velocity | | m/s | velocity at t = 0
t | time | t = \dfrac{v - v_0}{a} | s
\bar v | average velocity | \bar v = \dfrac{v_0 + v}{2} | m/s
s | distance | s = v_0\,t + \dfrac{a\,t^2}{2} | m | for motion in one direction equal to the displacement
\Delta v | change in velocity | \Delta v = v - v_0 | m/s
\Delta t | time in which the velocity changes | | s
:::
