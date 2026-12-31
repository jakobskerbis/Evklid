---
izvirnik: 753268aa84ca
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

For a long time, composers wrote the tempo only in words, for example *Allegro* (fast) or *Adagio* (slow). Every musician interpreted them in their own way. The same piece therefore sounded faster in one town than in another.

At the beginning of the 19th century, Johann Nepomuk Mälzel made and sold the **metronome**: a device that ticks at a steady rate. Beethoven was one of the first composers to write the number of beats per minute in the score. The heart of a metronome is a pendulum with a weight that you can slide along a rod to set the tempo.

The idea is older. Galileo Galilei noticed that for small displacements a pendulum takes the same time for one oscillation, no matter how far you displace it. Later, Christiaan Huygens used this to build the first accurate pendulum clock.

So what determines how fast something oscillates? You need the answer for a metronome, a clock, strings and a tuning fork, and also to understand sound and waves in the next lessons.

## Razlaga

**1. One example from start to finish.** We hang a mass of $0.4\,\mathrm{kg}$ on a spring with a spring constant of $k = 40\,\mathrm{N/m}$. The mass comes to rest in the **equilibrium position**, where its weight and the spring force are balanced. We pull it $5\,\mathrm{cm}$ down and release it. The mass oscillates up and down about the equilibrium position.

To describe an oscillation we need a few terms:

- the **displacement** $x$ is the distance from the equilibrium position;
- the **amplitude** $x_0$ is the greatest displacement, here $5\,\mathrm{cm}$;
- the **period** $t_0$ is the time of one complete oscillation, from the lowest position to the highest and back;
- the **frequency** $\nu = \dfrac{1}{t_0}$ tells us how many oscillations it makes per second.

With a stopwatch we measure $10$ oscillations in $6.3\,\mathrm{s}$. So one oscillation takes $t_0 = 0.63\,\mathrm{s}$, and the frequency is about $1.6\,\mathrm{Hz}$.

Why does the mass come back? When you displace it from the equilibrium position, the spring force and the weight are no longer balanced. Their resultant always points towards the equilibrium position and is proportional to the displacement: $F = k x$. This is why we measure the displacement from the equilibrium position.

| Position of the mass | Resultant force | Speed |
|---|---|---|
| at the bottom, $5\,\mathrm{cm}$ | $2\,\mathrm{N}$ up | $0$ |
| equilibrium, $x = 0$ | $0$ | greatest |
| at the top, $5\,\mathrm{cm}$ | $2\,\mathrm{N}$ down | $0$ |

In the extreme position the force is greatest and the speed is zero. The mass shoots through the equilibrium position at its greatest speed, because the force has been accelerating it all the way there.

**2. We change one quantity at a time.** We replace the mass with one twice as heavy, $0.8\,\mathrm{kg}$. We measure $t_0 = 0.89\,\mathrm{s}$. The period has not doubled; it has increased about $1.41$ times, that is $\sqrt{2}$ times. A stiffer spring (larger $k$), on the other hand, shortens the period.

:::premisli
We hang the mass on the first spring again, but this time we pull it $10\,\mathrm{cm}$ down. Predict: will the period be longer, shorter or the same?
---
The same. At twice the displacement the force is twice as large, so the mass covers a path twice as long at twice the speed. The time of an oscillation does not change. This is why a metronome ticks steadily even as its oscillation slowly dies away.
:::

**3. Generalisation.** From such measurements (and from Newton's law) we get the period of a mass on a spring:

$$t_0 = 2\pi\sqrt{\frac{m}{k}}$$

Let us check it on our example: $t_0 = 2\pi\sqrt{\dfrac{0.4}{40}} \approx 0.628\,\mathrm{s}$, which agrees with the measurement. The mass is in the numerator: a heavier mass oscillates more slowly. The spring constant is in the denominator: a stiffer spring oscillates faster. The amplitude is not in the equation.

The graph of displacement against time is a cosine curve. Such an oscillation is called **harmonic oscillation** (simple harmonic motion).

:::risba graf
opis: A graph of the displacement x in centimetres against time t in seconds for a mass on a spring with k = 40 N/m and an amplitude of 5 cm. The curve is a cosine and starts at 5 cm. In the app you change the mass with a slider; m = {m} kg is selected.
x: 0 .. 2 | 0,5 | t [s]
y: -6 .. 6 | 2 | x [cm]
drsnik: m | 0,1 .. 1,6 | 0,1 | 0,4 | mass in kg
f: 5*cos(x*sqrt(40/m)) | modra
podnapis: A mass m = {m} kg on a spring with k = 40 N/m
:::

Move the slider to $1.6\,\mathrm{kg}$, which is four times as much as $0.4\,\mathrm{kg}$. There are half as many oscillations in two seconds: four times the mass means twice the period.

**4. The simple pendulum.** A small mass on a long, light string is a **simple pendulum**. Here it is not a spring that pulls the mass back but the component of its weight that points along the arc towards the lowest position. For small displacements (up to about $10°$):

$$t_0 = 2\pi\sqrt{\frac{l}{g}}$$

Here $l$ is the length of the pendulum and $g = 9.81\,\mathrm{m/s^2}$ the acceleration due to gravity. The mass is not in the equation. A pendulum with a length of $1\,\mathrm{m}$ has a period of about $2.0\,\mathrm{s}$, so every second it passes from one extreme position to the other.

:::premisli
A heavier mass on a spring oscillates more slowly, but for a simple pendulum the mass has no effect. Why is there a difference?
---
With a spring, the force that pulls the mass back depends only on the spring ($F = kx$); the same force accelerates a heavier mass less. With a simple pendulum, the force that pulls it back comes from the weight. A mass twice as heavy has twice the weight, but also twice the mass that this force has to accelerate, so the acceleration stays the same.
:::

**5. Energy.** When you pull the mass into the extreme position, you do work. The spring stores it as **elastic energy**. When the mass is released, this is converted into **kinetic energy**. In the equilibrium position all the energy is kinetic, and in the other extreme position it is all elastic again. Without friction, the total energy is constant:

$$W = \frac{1}{2} k x_0^2$$

This is the elastic energy in the extreme position. In the equilibrium position the same energy is all kinetic:

$$W = \frac{1}{2} m v_0^2$$

Here $v_0$ is the greatest speed, which the mass has in the equilibrium position. For our example, $W = 0.05\,\mathrm{J}$ and $v_0 = 0.5\,\mathrm{m/s}$. For a hanging mass, $W$ already takes the weight into account, because we measure the displacement from the equilibrium position. In a simple pendulum, potential and kinetic energy are exchanged in the same way.

**Energy of a string pendulum.** In a string (simple) pendulum, the potential energy is gravitational. When you displace the mass by an angle $\varphi_0$, it rises above the lowest position by a height of

$$h = l(1 - \cos\varphi_0)$$

In the extreme position the energy of the oscillation is $W = mgh$, all of it potential. In the lowest position it is all kinetic. In the equation $mgh = \dfrac{1}{2} m v_0^2$ the mass cancels:

$$v_0 = \sqrt{2gh}$$

This calculation holds for any displacement, not only a small one.

In reality, friction and air resistance slowly take energy away. The amplitude decreases and the oscillation is **damped**. This is why the sound of a tuning fork dies away. A metronome, however, gets energy from a wound spring, so it keeps ticking.

**6. Displacement, velocity and acceleration over time.** For the calculation you need the **angular frequency** $\omega = \dfrac{2\pi}{t_0}$. The Matura formula sheet gives the relations as follows:

$$x = x_0 \sin\omega t$$

$$v = \omega x_0 \cos\omega t$$

$$a = -\omega^2 x_0 \sin\omega t$$

The angle $\omega t$ is in radians, so set your calculator to RAD. The form with the sine holds when we measure time from the moment when the mass passes through the equilibrium position in the positive direction. The graph in point 3 is a cosine, $x = x_0 \cos\omega t$, because there we measured time from the extreme position. Both forms describe the same oscillation; only the starting point for measuring time is different. In the Matura, calculate with the form from the formula sheet unless the problem says that the mass is in the extreme position at $t = 0$.

:::risba graf
opis: Graphs of displacement, velocity and acceleration for one oscillation, each divided by its greatest value, for a mass with ω = 10 per second and a period of 0.63 s. The displacement x/x₀ is a sine and starts at 0 going upwards. The velocity v/v₀ is a cosine and starts at 1, a quarter of an oscillation ahead of the displacement. The acceleration a/a₀ is the mirror image of the displacement: it starts at 0 going downwards.
x: 0 .. 1,3 | 0,2 | t [s]
y: -1,4 .. 1,4 | 0,5 | fraction of the greatest value
f: sin(10*x) | modra | 0 .. 1,3
f: cos(10*x) | oranžna črtkano | 0 .. 1,3
f: -sin(10*x) | rdeča debelo | 0 .. 1,3
napis: 0,16; 1 | x/x₀ | nad | modra
napis: 0,02; 1 | v/v₀ | nad desno | oranžna
napis: 0,16; -1 | a/a₀ | pod | rdeča
podnapis: Blue: displacement; orange dashed: velocity; thick red: acceleration
:::

The greatest speed is $v_0 = \omega x_0$, the greatest acceleration $a_0 = \omega^2 x_0$. From the graphs you can see:

- in the extreme position the velocity is zero, while the acceleration is greatest and points towards the equilibrium position;
- in the equilibrium position the velocity is greatest and the acceleration is zero;
- the velocity graph is a quarter of an oscillation ahead of the displacement graph, and the acceleration graph is the mirror image of the displacement graph: $a = -\omega^2 x$.

**Where $\omega^2 = \dfrac{k}{m}$ comes from.** If we take the direction into account, the resultant force is $F = -kx$: the minus tells us that it points towards the equilibrium position. Newton's law gives the equation $ma = -kx$. We substitute $a = -\omega^2 x$ into it and get the equation $m\omega^2 x = kx$. The displacement cancels and what remains is:

$$\omega^2 = \frac{k}{m}$$

Since $t_0 = \dfrac{2\pi}{\omega}$, it follows that $t_0 = 2\pi\sqrt{\dfrac{m}{k}}$ from point 3. For the mass from point 1, $\omega = 10\,\mathrm{s^{-1}}$.

## Rešeni primeri

### Example 1: a mass on a string as a metronome

A music teacher hangs a small mass on a string of length $80\,\mathrm{cm}$ and displaces it slightly. What are the period and the frequency?

**Podatki:** $l = 80\,\mathrm{cm}$, $g = 9.81\,\mathrm{m/s^2}$, small displacement
**Iščemo:** the period $t_0$ and the frequency $\nu$

:::formula
$t_0 = 2\pi\sqrt{\dfrac{l}{g}}$, then $\nu = \dfrac{1}{t_0}$
:::

**Rešitev:**

1. We convert the length to metres so that the units match $g$: $l = 0.8\,\mathrm{m}$.
2. $t_0 = 2\pi\sqrt{\dfrac{0.8\,\mathrm{m}}{9.81\,\mathrm{m/s^2}}} \approx 1.79\,\mathrm{s}$.
3. $\nu = \dfrac{1}{1.79\,\mathrm{s}} \approx 0.56\,\mathrm{Hz}$.
4. Answer: the pendulum makes one oscillation in $1.79\,\mathrm{s}$, and the frequency is $0.56\,\mathrm{Hz}$.

### Example 2: the energy of a mass on a spring

A mass of $0.25\,\mathrm{kg}$ oscillates on a spring with a spring constant of $100\,\mathrm{N/m}$ and an amplitude of $4\,\mathrm{cm}$. What is the energy of the oscillation and what is the greatest speed of the mass?

**Podatki:** $m = 0.25\,\mathrm{kg}$, $k = 100\,\mathrm{N/m}$, $x_0 = 4\,\mathrm{cm}$
**Iščemo:** the energy $W$ and the greatest speed $v_0$

:::formula
$W = \dfrac{1}{2} k x_0^2$, then from $W = \dfrac{1}{2} m v_0^2$ we express $v_0 = \sqrt{\dfrac{2W}{m}}$
:::

**Rešitev:**

1. Amplitude in metres: $x_0 = 0.04\,\mathrm{m}$.
2. In the extreme position all the energy is elastic: $W = \dfrac{1}{2} \cdot 100\,\mathrm{N/m} \cdot (0.04\,\mathrm{m})^2 = 0.08\,\mathrm{J}$.
3. In the equilibrium position all the energy is kinetic: $v_0 = \sqrt{\dfrac{2 \cdot 0.08\,\mathrm{J}}{0.25\,\mathrm{kg}}} = 0.8\,\mathrm{m/s}$.
4. Answer: the energy of the oscillation is $0.08\,\mathrm{J}$, and the mass shoots through the equilibrium position at a speed of $0.8\,\mathrm{m/s}$.

### Example 3: the length of a pendulum for a chosen tempo

For a drummer's practice we want a simple metronome made from a simple pendulum. A beat should be heard every time the mass is in an extreme position. How long must the pendulum be for a tempo of $120$ beats per minute?

**Podatki:** $120$ beats in $60\,\mathrm{s}$, a beat in every extreme position, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the length of the pendulum $l$

:::formula
from $t_0 = 2\pi\sqrt{\dfrac{l}{g}}$ we express $l = \dfrac{g\, t_0^2}{4\pi^2}$
:::

**Rešitev:**

1. Two beats per second mean $0.5\,\mathrm{s}$ between beats.
2. Between two beats the mass passes from one extreme position to the other, which is half an oscillation. A whole oscillation takes twice as long: $t_0 = 1\,\mathrm{s}$.
3. We square the equation and express $l$: $l = \dfrac{g\, t_0^2}{4\pi^2}$.
4. Substitute the data yourself, then check:

:::premisli
What is the length $l$? How would you have to change it for a tempo half as fast, $60$ beats per minute?
---
$l = \dfrac{9.81\,\mathrm{m/s^2} \cdot (1\,\mathrm{s})^2}{4\pi^2} \approx 0.248\,\mathrm{m}$, so about $25\,\mathrm{cm}$. For a tempo half as fast, the period must be twice as long and the length four times greater: about $0.99\,\mathrm{m}$.
:::

### Example 4: displacement, velocity and acceleration at a given time

A mass of $0.4\,\mathrm{kg}$ oscillates on a spring with a spring constant of $40\,\mathrm{N/m}$ and an amplitude of $5\,\mathrm{cm}$. At $t = 0$ it passes through the equilibrium position going upwards (the positive direction). What are the displacement, velocity and acceleration at $t = 0.2\,\mathrm{s}$?

**Podatki:** $m = 0.4\,\mathrm{kg}$, $k = 40\,\mathrm{N/m}$, $x_0 = 5\,\mathrm{cm}$, $t = 0.2\,\mathrm{s}$, equilibrium position at $t = 0$
**Iščemo:** the displacement $x$, velocity $v$ and acceleration $a$ at $t = 0.2\,\mathrm{s}$

:::formula
$\omega = \sqrt{\dfrac{k}{m}}$, then $x = x_0 \sin\omega t$, $v = \omega x_0 \cos\omega t$ and $a = -\omega^2 x_0 \sin\omega t$
:::

**Rešitev:**

1. $\omega = \sqrt{\dfrac{40\,\mathrm{N/m}}{0.4\,\mathrm{kg}}} = 10\,\mathrm{s^{-1}}$, so $\omega t = 2$ (in radians).
2. $x = 0.05\,\mathrm{m} \cdot \sin 2 \approx 0.045\,\mathrm{m}$.
3. The greatest speed is $v_0 = \omega x_0 = 0.5\,\mathrm{m/s}$.
4. $v = 0.5\,\mathrm{m/s} \cdot \cos 2$, that is $v \approx -0.21\,\mathrm{m/s}$.
5. The greatest acceleration is $a_0 = \omega^2 x_0 = 5\,\mathrm{m/s^2}$.
6. $a = -5\,\mathrm{m/s^2} \cdot \sin 2$, that is $a \approx -4.5\,\mathrm{m/s^2}$.
7. Answer: the mass is $4.5\,\mathrm{cm}$ above the equilibrium position and is already on its way back down at a speed of $0.21\,\mathrm{m/s}$. The acceleration of $4.5\,\mathrm{m/s^2}$ points downwards, towards the equilibrium position.

### Example 5: the energy of a swing

A child with a mass of $20\,\mathrm{kg}$ is swinging on a swing with ropes of length $2.5\,\mathrm{m}$. In the extreme position the ropes are displaced by $30°$ from the vertical. What is the energy of the oscillation and what is the speed in the lowest position? Neglect friction.

**Podatki:** $m = 20\,\mathrm{kg}$, $l = 2.5\,\mathrm{m}$, $\varphi_0 = 30°$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the energy of the oscillation $W$ and the speed $v_0$ in the lowest position

:::formula
$h = l(1 - \cos\varphi_0)$, $W = mgh$ and $v_0 = \sqrt{2gh}$
:::

**Rešitev:**

1. Rise in the extreme position: $1 - \cos 30° \approx 0.134$.
2. $h = 2.5\,\mathrm{m} \cdot 0.134 = 0.335\,\mathrm{m}$.
3. Energy: $W = 20 \cdot 9.81 \cdot 0.335\,\mathrm{J}$, that is approximately $65.7\,\mathrm{J}$.
4. In the lowest position all the energy is kinetic: $v_0 = \sqrt{2gh}$.
5. $v_0 = \sqrt{2 \cdot 9.81 \cdot 0.335}\,\mathrm{m/s}$, that is approximately $2.56\,\mathrm{m/s}$.
6. Answer: the energy of the oscillation is $65.7\,\mathrm{J}$, and in the lowest position the child has a speed of $2.56\,\mathrm{m/s}$. At $30°$ the oscillation is no longer completely harmonic, but the conservation of energy holds for any displacement.

## Pogoste napake

- **“A heavier mass on a string oscillates more slowly.”** This is true for a spring, not for a simple pendulum. The period of a simple pendulum is determined only by $l$ and $g$.
- **“Larger displacement, longer oscillation.”** At a larger displacement the force is also larger, so the mass covers the longer path faster. For small displacements the period is independent of the amplitude.
- **Swapping $m$ and $k$ under the root.** If you calculate $2\pi\sqrt{\dfrac{k}{m}}$, you get a nonsensically long time. Check that it makes sense: a heavier mass must oscillate more slowly, so $m$ is in the numerator.
- **Half an oscillation instead of a whole one.** The path from one extreme position to the other is half an oscillation. The period is the time it takes the mass to return to the same position and move in the same direction.
- **Amplitude in centimetres or without the square.** In $W = \dfrac{1}{2} k x_0^2$ enter $x_0$ in metres and square it; otherwise the energy is completely wrong, with centimetres as much as $10\,000$ times too large.

## Povzetek

- An oscillation is motion back and forth about an equilibrium position. It is described by the displacement $x$, amplitude $x_0$, period $t_0$ and frequency $\nu = \dfrac{1}{t_0}$.
- The force that pulls the mass back is proportional to the displacement ($F = kx$); such an oscillation is harmonic, and the graph $x(t)$ is a cosine curve.
- Mass on a spring: $t_0 = 2\pi\sqrt{\dfrac{m}{k}}$. A heavier mass oscillates more slowly, a stiffer spring faster.
- Simple pendulum at small displacements: $t_0 = 2\pi\sqrt{\dfrac{l}{g}}$; mass and amplitude have no effect. A pendulum four times longer has twice the period.
- Energy passes back and forth between elastic (potential) and kinetic energy: $W = \dfrac{1}{2} k x_0^2 = \dfrac{1}{2} m v_0^2$. Friction damps the oscillation.
- Formula sheet: $x = x_0 \sin\omega t$, $v = \omega x_0 \cos\omega t$, $a = -\omega^2 x_0 \sin\omega t$; from $ma = -kx$ it follows that $\omega^2 = \dfrac{k}{m}$.
- String pendulum: rise $h = l(1 - \cos\varphi_0)$, speed in the lowest position $v_0 = \sqrt{2gh}$.
- Uses: metronome, pendulum clock, tuning fork.

## Drugače: Z analogijo

From the previous lesson you know the oscillating circuit with a capacitor and a coil. A mass on a spring is its mechanical twin:

| Mass on a spring | Oscillating circuit |
|---|---|
| displacement $x$ | charge $Q$ |
| velocity $v$ | current $I$ |
| mass $m$ | inductance $L$ |
| spring constant $k$ | $\dfrac{1}{C}$ |
| elastic energy | electrical energy |
| kinetic energy | magnetic energy |
| $t_0 = 2\pi\sqrt{\dfrac{m}{k}}$ | $t_0 = 2\pi\sqrt{LC}$ |

When the capacitor is full, no current flows, just as the mass is at rest in the extreme position. When the capacitor is empty, the current is greatest, just as the speed of the mass is greatest in the equilibrium position. Mass resists a change in velocity in the same way as a coil resists a change in current. The resistance of the wires damps the oscillating circuit, friction damps the mass on a spring.

## Drugače: Bolj natančno

**Angular frequency.** The displacement in harmonic oscillation is $x = x_0 \cos(\omega t)$ (measuring time from the extreme position, point 6), where $\omega = \dfrac{2\pi}{t_0}$ is the angular frequency. For a mass on a spring, $\omega = \sqrt{\dfrac{k}{m}}$. The greatest speed is $v_0 = \omega x_0$, the greatest acceleration $a_0 = \omega^2 x_0$.

For the mass from the explanation, $\omega = 10\,\mathrm{s^{-1}}$. The greatest speed is $10 \cdot 0.05 = 0.5\,\mathrm{m/s}$, the same as from the energy. The greatest acceleration is $10^2 \cdot 0.05 = 5\,\mathrm{m/s^2}$, the same as from the force of $2\,\mathrm{N}$ on $0.4\,\mathrm{kg}$.

**How small is a “small displacement”?** In a simple pendulum, the force that pulls it back is $mg\sin\varphi$. Only at small angles is $\sin\varphi$ approximately proportional to the angle, making the oscillation harmonic. At larger displacements the period is somewhat longer:

| Amplitude | The period is longer by |
|---|---|
| $10°$ | $0.2\,\%$ |
| $30°$ | $1.7\,\%$ |
| $60°$ | $7.3\,\%$ |

A clock with a pendulum swinging through $10°$ instead of $1°$ would lose almost three minutes a day. This is why pendulum clocks have small displacements.

**Sound.** A prong of a tuning fork for the note A oscillates at a frequency of $440\,\mathrm{Hz}$, and its period is about $2.27\,\mathrm{ms}$. The pitch of a note is determined by the frequency, the loudness by the amplitude. Since the oscillation is almost harmonic, the note keeps the same pitch even as it dies away.

## Preveri se

? Three of these changes alter the period of a mass on a spring. Which one is the exception?
- We replace the mass with a heavier one.
~ The mass is in the equation $t_0 = 2\pi\sqrt{\dfrac{m}{k}}$; a heavier mass oscillates more slowly.
- We replace the spring with a stiffer one.
~ The spring constant $k$ is in the equation; a stiffer spring speeds the oscillation up.
+ We pull the mass further from the equilibrium position at the start.
- We replace the spring with a softer one.
~ A softer spring has a smaller $k$, so the period is longer.
> The amplitude is not in the equation: at a larger displacement the force is larger, and the mass covers the longer path faster.

? A mass of $0.5\,\mathrm{kg}$ oscillates on a spring with a spring constant of $50\,\mathrm{N/m}$. What is the period?
- $62.8\,\mathrm{s}$
~ You swapped $m$ and $k$ under the root. A heavier mass oscillates more slowly, so the mass is in the numerator.
- $0.1\,\mathrm{s}$
~ This is only the root. You forgot to multiply by $2\pi$.
+ $0.63\,\mathrm{s}$
> $t_0 = 2\pi\sqrt{\dfrac{0.5\,\mathrm{kg}}{50\,\mathrm{N/m}}} = 2\pi \cdot 0.1\,\mathrm{s} \approx 0.63\,\mathrm{s}$.

? A pendulum clock with a metal pendulum runs slow in the summer heat. What is the cause?
- Warmer air slows the pendulum down more, so the oscillation is slower.
~ Air resistance reduces the amplitude but hardly changes the period.
+ The metal rod heats up and gets longer, and a longer pendulum has a longer period.
- The mass heats up and becomes heavier, so it oscillates more slowly.
~ The mass does not change on heating, and in a simple pendulum it does not affect the period anyway.
> $t_0 = 2\pi\sqrt{\dfrac{l}{g}}$: a larger $l$ means a longer oscillation, so the clock makes fewer oscillations per day and runs slow.

? A student calculates the energy of a mass of $0.2\,\mathrm{kg}$ on a spring with $k = 80\,\mathrm{N/m}$ at an amplitude of $5\,\mathrm{cm}$. Step 1: $x_0 = 0.05\,\mathrm{m}$. Step 2: $W = \dfrac{1}{2} \cdot 80 \cdot 0.05 = 2\,\mathrm{J}$. Step 3: $v_0 = \sqrt{\dfrac{2W}{m}}$. Which step is wrong?
- Step 1
~ The conversion is correct: $5\,\mathrm{cm} = 0.05\,\mathrm{m}$.
+ Step 2
- Step 3
~ The relation for the greatest speed is correct; only the energy entered into it is wrong.
- None, all the steps are correct.
~ The amplitude in the formula for the energy is squared, but the student did not square it.
> The correct result is $W = \dfrac{1}{2} \cdot 80 \cdot 0.05^2 = 0.1\,\mathrm{J}$ and then $v_0 = 1\,\mathrm{m/s}$.

? A child was swinging on a swing. His father, who is three times heavier, sits on the same swing and swings with small displacements. What happens to the period?
- It becomes longer, because the father is heavier.
~ A heavier person has a greater weight pulling them back towards the lowest position, but also a greater mass; the acceleration stays the same.
- It becomes shorter, because a greater weight pulls down more strongly.
~ A greater weight also has to accelerate a greater mass; the effects cancel out.
+ It stays about the same, because the length of the ropes stays the same.
> A swing is approximately a simple pendulum: $t_0 = 2\pi\sqrt{\dfrac{l}{g}}$ depends only on the length and $g$, not on the mass.

? What is the period of a simple pendulum with a length of $2.25\,\mathrm{m}$ at small displacements? Take $g = 9.81\,\mathrm{m/s^2}$. (To the nearest hundredth of a second.)
= 3.01 s | 0.02
~ 0.48 | You forgot to multiply by $2\pi$.
~ 1.44 | You forgot to take the square root: $t_0 = 2\pi\sqrt{\dfrac{l}{g}}$.
> $t_0 = 2\pi\sqrt{\dfrac{2.25\,\mathrm{m}}{9.81\,\mathrm{m/s^2}}} \approx 2\pi \cdot 0.479\,\mathrm{s} \approx 3.01\,\mathrm{s}$.

? A mass of $0.40\,\mathrm{kg}$ oscillates on a spring with an amplitude of $10\,\mathrm{cm}$. It passes through the equilibrium position at a speed of $1.0\,\mathrm{m/s}$. What is the spring constant?
= 40 N/m | 0.5
~ 4 | You have to square the amplitude: $k = \dfrac{m v_0^2}{x_0^2}$.
~ 0.004 | You must enter the amplitude in metres: $10\,\mathrm{cm} = 0.10\,\mathrm{m}$.
> Energy is conserved: $\dfrac{1}{2} k x_0^2 = \dfrac{1}{2} m v_0^2$, so $k = \dfrac{m v_0^2}{x_0^2} = \dfrac{0.40\,\mathrm{kg} \cdot (1.0\,\mathrm{m/s})^2}{(0.10\,\mathrm{m})^2} = 40\,\mathrm{N/m}$.

? The graph shows the displacement of a mass on a spring, $x = x_0 \sin\omega t$. At which marked point is the speed greatest and the acceleration zero?
:::risba graf
opis: A graph of the displacement x in centimetres against time t in seconds. A sine curve with an amplitude of 4 cm and a period of 0.8 s starts at 0. Point A is at t = 0.2 s at the top (4 cm), point B at t = 0.4 s on the axis (0 cm), point C at t = 0.6 s at the bottom (−4 cm).
x: 0 .. 0,8 | 0,2 | t [s]
y: -5 .. 5 | 2 | x [cm]
f: 4*sin(7,854*x) | modra
točka: 0,2; 4 | A | nad
točka: 0,4; 0 | B | desno
točka: 0,6; -4 | C | pod
:::
- A
~ A is an extreme position: the mass is momentarily at rest, but the acceleration is greatest there.
+ B
- C
~ C is also an extreme position: the velocity is zero, and the acceleration is greatest and points upwards.
- At none of them, the acceleration is never zero.
~ When passing through the equilibrium position the resultant force is zero, so the acceleration is zero too ($a = -\omega^2 x$).
> At B the mass passes through the equilibrium position: $x = 0$, so $a = 0$, while the speed is greatest (the graph is steepest there).

? A mass oscillates according to $x = x_0 \sin\omega t$ with $x_0 = 8\,\mathrm{cm}$ and $\omega = 5\,\mathrm{s^{-1}}$. What is its velocity at $t = 0.1\,\mathrm{s}$? (To the nearest hundredth of a m/s.)
= 0.35 m/s | 0.01
~ 0.40 | Your calculator was set to degrees. The angle $\omega t = 0.5$ is in radians.
~ 0.19 | For the velocity use the cosine: $v = \omega x_0 \cos\omega t$.
> $v = \omega x_0 \cos\omega t = 5\,\mathrm{s^{-1}} \cdot 0.08\,\mathrm{m} \cdot \cos 0.5 \approx 0.35\,\mathrm{m/s}$.

? When a mass on a spring is $4\,\mathrm{cm}$ from the equilibrium position, it has an acceleration of $1.6\,\mathrm{m/s^2}$. What is the period? You do not know the mass or the spring constant. (To the nearest hundredth of a second.)
= 0.99 s | 0.01
~ 9.93 | Enter the displacement in metres: $4\,\mathrm{cm} = 0.04\,\mathrm{m}$.
~ 0.16 | $\dfrac{a}{x}$ is $\omega^2$, not $\omega$: take the square root first.
> From $ma = -kx$ it follows that $a = -\omega^2 x$, so $\omega^2 = \dfrac{1.6}{0.04}\,\mathrm{s^{-2}} = 40\,\mathrm{s^{-2}}$. Then $\omega \approx 6.32\,\mathrm{s^{-1}}$ and $t_0 = \dfrac{2\pi}{\omega} \approx 0.99\,\mathrm{s}$.

? We displace a string pendulum with a length of $1.2\,\mathrm{m}$ by $20°$ and release it. What is the speed of the mass in the lowest position? Take $g = 9.81\,\mathrm{m/s^2}$. (To the nearest hundredth of a m/s.)
= 1.19 m/s | 0.02
~ 4.70 | The rise is $h = l(1 - \cos\varphi_0)$, not $l\cos\varphi_0$.
~ 2.84 | The rise is $h = l(1 - \cos\varphi_0)$, not $l\sin\varphi_0$.
> $h = 1.2\,\mathrm{m} \cdot (1 - \cos 20°) \approx 0.072\,\mathrm{m}$, then $v_0 = \sqrt{2gh} \approx 1.19\,\mathrm{m/s}$.

:::simboli
t_0 | period | | s | time of one complete oscillation
t | time | | s | measured from the chosen start
\nu | frequency | \nu = \frac{1}{t_0} | Hz
m | mass of the oscillating body | | kg
k | spring constant | | N/m
l | length of the pendulum | | m
g | acceleration due to gravity | | m/s^2 | $9.81\,\mathrm{m/s^2}$
x | displacement from the equilibrium position | | m
x_0 | amplitude (greatest displacement) | | m
F | force that pulls the mass back | F = k x | N | resultant of the spring force and the weight, points towards the equilibrium position
W | energy of the oscillation | W = \frac{1}{2} k x_0^2 | J | constant if there is no friction
v_0 | greatest speed | v_0 = \sqrt{\frac{2W}{m}} | m/s | in the equilibrium position
\omega | angular frequency | \omega = \frac{2\pi}{t_0} | s^{-1} | for a mass on a spring $\omega^2 = \frac{k}{m}$
v | velocity of the mass | v = \omega x_0 \cos\omega t | m/s
a | acceleration of the mass | a = -\omega^2 x_0 \sin\omega t | m/s^2 | points towards the equilibrium position
a_0 | greatest acceleration | a_0 = \omega^2 x_0 | m/s^2 | in the extreme position
\varphi_0 | greatest angular displacement of the string pendulum | | ^\circ
h | rise of the mass above the lowest position | h = l(1 - \cos\varphi_0) | m
:::
