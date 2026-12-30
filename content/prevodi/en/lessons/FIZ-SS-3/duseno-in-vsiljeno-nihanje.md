---
izvirnik: 2fe5fd02d099
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

:::skica nihanje/vedri
opis: A building site. On the left, a worker walks with long, quick steps carrying a bucket; water splashes over the rim, his trousers are wet and there is a puddle behind him. On the right, his co-worker walks more slowly with an identical bucket, and the water in it is calm.
:::

You are carrying a bucket of water across a building site to mix mortar. The bucket is $28\,\mathrm{cm}$ wide and you are walking quite normally: $1.8$ steps per second. After twenty steps, half a litre of water is on your trousers. Your co-worker carries an identical bucket, takes only $1.2$ steps per second and spills nothing.

Your steps were not more forceful. What decided it was the **rhythm**: water in a bucket this size sloshes back and forth on its own about $1.8$ times per second. Why does matching the rhythm matter so much? And why does the water settle when you put the bucket down? The same answer tells you why a machine in a workshop shakes at certain rotation speeds and why a carpenter reinforces a footbridge that is already strong enough.

## Razlaga

**1. A familiar oscillation and a new one.** Until now, the pendulum has had a constant amplitude. Such an **undamped oscillation** is a simplification without friction or drag. A plank on scaffolding behaves differently. When you jump off it, it oscillates $4$ times per second, but each oscillation reaches less far than the one before.

:::skica nihanje/deska
opis: Interactive sketch. We displace a plank on scaffolding and release it; next to it, a graph of displacement in millimetres against time is drawn. With an initial displacement of 10 mm and q = 0.80, the peaks are 10, 8, 6.4, 5.1 and 4.1 mm, and the interval between them is always 0.25 s. Thin grey envelopes connect the peaks at the top and bottom; the dashed curve is the undamped oscillation. The student changes the displacement and the ratio q.
:::

:::premisli
After three oscillations, the amplitude of the plank is only about half the initial one. How long do you think the fourth oscillation takes compared with the first? Make a prediction, then check it on the graph.
---
Almost exactly as long. The peaks follow each other every $0.25\,\mathrm{s}$. The path is shorter, but the plank also covers it more slowly. Even in undamped oscillation, the period did not depend on the amplitude.
:::

An oscillation whose amplitude decreases because of friction and drag is a **damped oscillation**. The decrease in amplitude is called **decay**. It is caused by forces that oppose the motion: air resistance, friction in bearings, internal friction in a material that bends. In an oscillating circuit, energy is carried away by the electrical resistance of the wires.

**2. How the amplitude decays.** Let us write down the peaks from the graph. The last column will be explained in point 3.

| Oscillation $N$ | Amplitude | Fraction of energy |
|---|---|---|
| $0$ | $10\,\mathrm{mm}$ | $100\,\%$ |
| $1$ | $8\,\mathrm{mm}$ | $64\,\%$ |
| $2$ | $6.4\,\mathrm{mm}$ | $41\,\%$ |
| $3$ | $5.1\,\mathrm{mm}$ | $26\,\%$ |

The differences between the rows are not equal: $2\,\mathrm{mm}$; $1.6\,\mathrm{mm}$; approximately $1.3\,\mathrm{mm}$. What stays the same is the **ratio** $q$ of the next amplitude to the previous one, here $q = 0.8$. So with every oscillation we multiply the initial amplitude $x_0$ by $q$ once more. After $N$ oscillations what remains is

$$x_N = x_0\, q^N$$

This kind of decay is **exponential**: in equal time intervals the amplitude decreases by the same *factor*, not by the same number of millimetres. The thin grey curves on the graph of the plank, which connect the peaks at the top and bottom, are the **envelopes**. They get closer and closer to zero.

The time in which the amplitude halves is the **half-life** $t_{1/2}$. We use it to calculate the amplitude at any time $t$; $x_0(0)$ is the initial amplitude:

$$x_0(t) = x_0(0) \cdot \left(\frac{1}{2}\right)^{t/t_{1/2}}$$

The amplitude of the plank halves in about $0.78\,\mathrm{s}$, that is, in just over three oscillations. After $1.55\,\mathrm{s}$ a quarter of the initial amplitude remains.

A smaller $q$ means stronger damping, so the half-life is also shorter. If the damping is very strong, the body does not oscillate at all but slowly returns to its equilibrium position. This is how a door closer works.

:::skica nihanje/samozapiralo
opis: A door left ajar with a door closer at its top edge. In the cross-section of the cylinder, a spring pushes a piston, while oil slowly flows through a narrow opening in the piston. A graph of displacement against time. With weak damping, the body oscillates several times about the equilibrium position; with very strong damping, it slowly approaches the equilibrium position and does not cross it.
:::

**3. Where the energy goes.** In undamped oscillation, energy only passes back and forth between elastic and kinetic energy, and the sum is constant. In damped oscillation, some of the energy drains away in every oscillation: air resistance and friction in the wood convert it into internal energy, and the plank and the air warm up very slightly.

In the extreme position the plank is momentarily at rest, so all the energy there is elastic. At the start it is $W_0 = \frac{1}{2} k x_0^2$, and after $N$ oscillations $W_N = \frac{1}{2} k x_N^2$, where $k$ is the stiffness of the plank. The energy is therefore proportional to the **square** of the amplitude. When the amplitude falls to $0.8$ of the previous one, the energy falls to $0.8^2 = 0.64$ of the previous one:

$$\frac{W_N}{W_0} = \left(\frac{x_N}{x_0}\right)^2$$

:::skica nihanje/energija
opis: Four successive extreme positions of the plank with amplitudes 10, 8, 6.4 and 5.1 mm. Below each one is a square with a side proportional to the amplitude. The areas of the squares are 100, 64, 41 and 26 per cent of the first.
:::

With weak damping, the percentage of energy lost is almost twice the percentage by which the amplitude falls. If the amplitude falls by $10\,\%$ in one oscillation, $0.9^2 = 0.81$ of the energy remains, while $19\,\%$ of the energy is lost.

:::premisli
The amplitude of a pendulum halves every $3\,\mathrm{s}$. What fraction of the initial amplitude and what fraction of the initial energy does it have after $9\,\mathrm{s}$?
---
Three half-lives pass in $9\,\mathrm{s}$. The amplitude is $\left(\frac{1}{2}\right)^3 = \frac{1}{8}$ of the initial one. The energy goes with the square of the amplitude: $\left(\frac{1}{8}\right)^2 = \frac{1}{64}$, that is about $1.6\,\%$ of the initial energy.
:::

**4. One push or constant pushing.** After the jump, the plank is left to itself. It oscillates with a frequency determined by its mass and elasticity. This is the **natural frequency** $\nu_0$, which you already know from the oscillating circuit. For a mass on a spring you get it from the period $t_0 = 2\pi\sqrt{\frac{m}{k}}$, since $\nu_0 = \frac{1}{t_0}$:

$$\nu_0 = \frac{1}{2\pi}\sqrt{\frac{k}{m}}$$

Now we attach a device to the plank that constantly pushes and pulls it in turn with frequency $\nu$. At first the motion is irregular, then it settles. The plank oscillates with the frequency of the **device**, not with its own. This is a **forced oscillation**, and $\nu$ is the driving frequency.

| | Undamped | Damped | Forced |
|---|---|---|---|
| Amplitude | constant | decays | settles |
| Frequency | $\nu_0$ | almost $\nu_0$ | $\nu$ |
| Energy | constant | drains away | drains away and flows in |

**5. How large is the amplitude of a forced oscillation?** Let the device always push with the same size of force while we change only the frequency. With very slow pushing, the plank is displaced by $1\,\mathrm{mm}$.

:::premisli
The natural frequency of the plank is $4\,\mathrm{Hz}$. We set the device to $8\,\mathrm{Hz}$; the force stays the same. Will the amplitude be greater than $1\,\mathrm{mm}$, equal to it or smaller? Why?
---
Smaller, about $0.3\,\mathrm{mm}$. The force changes direction so quickly that the plank, because of its mass, has barely moved when the device is already pulling it back. So faster shaking does not necessarily mean a larger amplitude.
:::

If we measure the amplitude at each frequency, we get a **resonance curve**:

:::skica nihanje/resonanca
opis: Interactive sketch. A device with variable frequency pushes a plank with a natural frequency of 4 Hz. The resonance curve from 0 to 10 Hz starts at 1 mm and peaks at 4 Hz: about 14 mm with weak damping, about 5 mm with stronger damping. The student changes the driving frequency and the damping.
:::

With weak damping, the peak is where $\nu = \nu_0$. The phenomenon in which a body oscillates with a large amplitude when the driving frequency matches its natural frequency is **resonance**.

**6. Where does the large amplitude come from if the force is the same?** At resonance, the force always pushes in the direction of motion, so it supplies energy to the plank all the time. At other frequencies, it slows the plank down for part of the oscillation. But the losses also grow with the amplitude, since the plank moves faster and drag slows it down more. The amplitude therefore grows only until the damping takes away as much energy in one oscillation as the device supplies.

:::skica nihanje/sila-in-hitrost
opis: At resonance, the force and the velocity point in the same direction in all four quarters of the oscillation: the force supplies energy all the time. At twice the natural frequency, the force and the velocity point in the same direction in the first and third quarters and in opposite directions in the second and fourth: the force alternately supplies energy and slows the body down.
:::

With stronger damping, this balance is reached at a smaller amplitude, so the peak is lower. The curve is also less steep near it, so we say that the peak is wider.

**7. Back to the bucket.** The water has $\nu_0 \approx 1.8\,\mathrm{Hz}$, and your steps were pushing it with $\nu = 1.8\,\mathrm{Hz}$. Walking more slowly is enough to avoid resonance. When you put the bucket down, there is no more driving: the water undergoes damped oscillation and settles.

:::skica nihanje/vedro
opis: Interactive sketch. A bucket of water that the student moves left and right or sets walking. At 1.8 steps per second, the wave grows with every step and splashes over the rim; at 1.2 it stays low. The natural frequency of the water is 1.8 Hz.
:::

In the sketch below (“Mass on a spring”), $k = 40\,\mathrm{N/m}$ and $m = 1\,\mathrm{kg}$ at first. Read off the natural frequency. This is the rhythm with which you would have to push the mass to make it oscillate most strongly. Then double the mass by adding a second one: the natural frequency drops from $1.01\,\mathrm{Hz}$ to $0.71\,\mathrm{Hz}$. Notice also that the amplitude does not decay, because the sketch does not take damping into account. In the simulation below (“Oscillation of a mass on a spring”), change the amplitude as well and check that the natural frequency stays the same.

:::skica nihanje/vzmet
opis: Interactive sketch. A mass on a spring oscillates without damping; next to it is the trace of its displacement over time. At 40 N/m and 1 kg, the natural frequency is 1.01 Hz; at 2 kg it is 0.71 Hz. The student adds masses and changes the spring constant.
:::

Resonance is sometimes desirable: a radio receiver uses it to select a station by tuning the natural frequency of its oscillating circuit to the frequency of the transmitter. The resistance of the circuit must be small: the peak is then high and narrow, so the receiver can separate two stations with nearby frequencies.

In machines, bridges and buildings we avoid resonance by changing $\nu$ or $\nu_0$, or by increasing the damping. This is why a car has **shock absorbers** (dampers) next to its springs: after a bump, the car body settles within one or two oscillations. With worn shock absorbers it keeps bouncing for a long time.

## Rešeni primeri

### Example 1: a plumb bob in a bucket

A bricklayer hangs up a plumb line and dips the bob into a bucket of water so that it settles sooner. The initial amplitude is $40\,\mathrm{mm}$, and each following one is $70\,\%$ of the previous one. What is the amplitude after three oscillations, and what fraction of the energy is still left then?

:::skica nihanje/svincnica
opis: A beam lies between two wooden trestles. A plumb line hangs from it; the bob is immersed in a bucket of water and displaced 40 mm from the equilibrium position.
:::

**Podatki:** $x_0 = 40\,\mathrm{mm}$, $q = 0.70$, $N = 3$
**Iščemo:** the amplitude $x_3$ and the fraction of energy $\dfrac{W_3}{W_0}$

:::formula
$x_N = x_0\, q^N$

$\dfrac{W_N}{W_0} = \left(\dfrac{x_N}{x_0}\right)^2$
:::

**Rešitev:**

1. Each oscillation multiplies the amplitude by the same number, so we use a power: $0.70^3 = 0.343$.
2. Amplitude: $x_3 = 40\,\mathrm{mm} \cdot 0.343 = 13.72\,\mathrm{mm} \approx 14\,\mathrm{mm}$.
3. The energy is proportional to the square of the amplitude, so we square the ratio of the amplitudes: $0.343^2 \approx 0.12$.
4. Answer: after three oscillations the amplitude is about $14\,\mathrm{mm}$, and only around $12\,\%$ of the energy is left.

:::skica nihanje/svincnica-odmiki
opis: The displacements of the plumb bob in the extreme positions after 0, 1, 2 and 3 oscillations: 40, 28, 19.6 and 13.7 mm. Each is 0.70 of the previous one.
:::

### Example 2: a compressor on rubber feet

A compressor with a mass of $40\,\mathrm{kg}$ stands on rubber feet that together act as a spring with a spring constant of $160\,000\,\mathrm{N/m}$. During operation, the motor turns at $1500$ revolutions per minute and jolts the casing once per revolution. Is the compressor in resonance during operation? At how many revolutions per minute would it be?

:::skica nihanje/kompresor
opis: A compressor with a red pressure tank, a motor and a pump stands on rubber feet that act as a spring with a spring constant of 160 000 N/m. The mass is 40 kg and the motor turns at 1500 revolutions per minute.
:::

**Podatki:** $m = 40\,\mathrm{kg}$, $k = 160\,000\,\mathrm{N/m}$, $1500$ revolutions per minute
**Iščemo:** the driving frequency $\nu$, the natural frequency $\nu_0$ and the revolutions per minute at resonance

:::formula
$\nu_0 = \dfrac{1}{2\pi}\sqrt{\dfrac{k}{m}}$

Resonance: $\nu = \nu_0$
:::

**Rešitev:**

1. We convert revolutions per minute into hertz, because we are comparing frequencies in the same unit: $\nu = \dfrac{1500}{60\,\mathrm{s}} = 25\,\mathrm{Hz}$.
2. The natural frequency is determined by the mass and the elasticity of the feet. First the root: $\sqrt{\dfrac{160\,000}{40}} = \sqrt{4000} \approx 63.2$ (unit $\mathrm{s^{-1}}$).
3. Natural frequency: $\nu_0 = \dfrac{63.2\,\mathrm{s^{-1}}}{2\pi} \approx 10.1\,\mathrm{Hz}$. This is considerably less than $25\,\mathrm{Hz}$, so there is no resonance during operation.
4. At resonance, the motor would jolt the casing $10.1$ times per second, that is $10.1 \cdot 60 = 606$ times per minute, around $600$ times.
5. Answer: the compressor is not in resonance during operation. It reaches resonance at about $600$ revolutions per minute. The motor passes through this value every time it starts and stops, so the compressor shakes strongly for a moment then.

:::skica nihanje/kompresor-zagon
opis: Interactive sketch. A compressor on rubber feet and a graph of its shaking against revolutions per minute. The peak is at 600 revolutions per minute, five times higher than during operation at 1500. The student starts the motor, switches it off or sets the revolutions manually.
:::

### Example 3: a swaying footbridge

A carpenter puts up a wooden footbridge and tests it: he jumps on it once and measures $12$ oscillations in $6.0\,\mathrm{s}$. People cross the footbridge at about $2$ steps per second. Why is this a problem? How many times greater must the stiffness of the footbridge be for its natural frequency to rise to $3.0\,\mathrm{Hz}$ with the same mass?

:::skica nihanje/brv
opis: A pedestrian walks across a thin wooden footbridge, which sways strongly up and down under him. The same footbridge with an extra beam and two diagonal supports bends only slightly under the pedestrian.
:::

**Podatki:** $12$ oscillations in $6.0\,\mathrm{s}$, walking $\nu = 2\,\mathrm{Hz}$, desired natural frequency $\nu_2 = 3.0\,\mathrm{Hz}$, the mass stays the same
**Iščemo:** the present natural frequency $\nu_1$ and the ratio $\dfrac{k_2}{k_1}$

:::formula
From $\nu_0 = \dfrac{1}{2\pi}\sqrt{\dfrac{k}{m}}$ with the same mass it follows that

$\dfrac{k_2}{k_1} = \left(\dfrac{\nu_2}{\nu_1}\right)^2$
:::

**Rešitev:**

1. After a single jump the footbridge is left to itself, so the test shows its natural frequency: $\nu_1 = \dfrac{12}{6.0\,\mathrm{s}} = 2.0\,\mathrm{Hz}$.
2. The steps have the same frequency, $2\,\mathrm{Hz}$. Walking drives the footbridge at resonance, so it can oscillate strongly even under a single pedestrian.
3. The natural frequency is proportional to the square root of $k$, so $k$ is proportional to the square of the frequency: $\dfrac{k_2}{k_1} = \left(\dfrac{3.0}{2.0}\right)^2 = 2.25$.
4. Answer: the footbridge oscillates in the rhythm of walking. The carpenter must increase the stiffness by a factor of $2.25$, for example with extra beams. As these also have some weight, the increase must actually be slightly larger still.

### Example 4: your turn

A load hangs from a crane on a rope $36\,\mathrm{m}$ long. Gusts of wind come about every $12\,\mathrm{s}$ and the load swings more and more. The crane operator shortens the rope to $16\,\mathrm{m}$. Was this the right thing to do? Use $g = 9.81\,\mathrm{m/s^2}$ in your calculation.

:::skica nihanje/zerjav
opis: A tower crane with a load on a rope 36 m long; the load is swinging and the wind gusts every 12 s. A tower crane with a load on a rope 16 m long; the wind still gusts every 12 s.
:::

**Podatki:** $l_1 = 36\,\mathrm{m}$, $l_2 = 16\,\mathrm{m}$, time between gusts $12\,\mathrm{s}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the natural periods of the load before and after shortening

:::formula
$t_0 = 2\pi\sqrt{\dfrac{l}{g}}$
:::

**Rešitev:**

1. A load on a rope is a pendulum. With the long rope, $t_0 = 2\pi\sqrt{\dfrac{36}{9.81}}\,\mathrm{s} \approx 12.0\,\mathrm{s}$.
2. Equal times also mean equal frequencies, so the gusts were swinging the load at resonance.
3. Calculate the period with the shorter rope and decide:

:::premisli
What is $t_0$ at $l_2 = 16\,\mathrm{m}$ and what does this mean for the swinging?
---
$t_0 = 2\pi\sqrt{\dfrac{16}{9.81}}\,\mathrm{s} \approx 8.0\,\mathrm{s}$. Gusts every $12\,\mathrm{s}$ no longer match the oscillation. The crane operator did the right thing: there is no resonance and the damping gradually reduces the swinging.
:::

## Pogoste napake

- **“Each oscillation takes away $10\,\%$, so it is all over after ten oscillations.”** This way you always subtract $10\,\%$ of the *initial* amplitude. In reality, $10\,\%$ of the *current* amplitude is lost each time, so you multiply: $0.9^{10} \approx 0.35$. After ten oscillations, about a third of the amplitude is still left.

  :::skica nihanje/napaka-odstevanje
  opis: Wrong: the peaks fall along a straight line and are at zero after ten oscillations. Right: the peaks are 1, 0.9, 0.81 and so on, and after ten oscillations 0.35 of the initial amplitude remains.
  :::

- **“Half the amplitude, half the energy.”** The energy is proportional to the square of the amplitude. At half the amplitude, only a quarter of the energy is left.

  :::skica nihanje/napaka-energija
  opis: Wrong: at half the amplitude, half of the square is shaded. Right: a square with half the side covers only a quarter of the large square.
  :::

- **“A body always oscillates with its natural frequency.”** This is true when you leave it alone after a push. As long as something keeps pushing it, it takes on the driving frequency $\nu$. The natural frequency only tells you at which $\nu$ the response will be greatest.
- **“A strong oscillation means a strong force.”** This conclusion overlooks the frequency. A weak force in the right rhythm can make a body oscillate more than a large one in the wrong rhythm. First compare $\nu$ and $\nu_0$, and only then the size of the force.

## Povzetek

- **Damped oscillation**: the amplitude decays because of friction and drag, while the period stays almost the same.
- Successive amplitudes are in a constant ratio $q$:

$$x_N = x_0\, q^N$$

- The decay is **exponential**: in every half-life $t_{1/2}$ the amplitude halves.
- The energy is proportional to the square of the amplitude; it drains away into internal energy.
- The **natural frequency** $\nu_0$ is the frequency with which a body oscillates when left to itself.
- **Forced oscillation**: an external force constantly drives the body, which oscillates with the driving frequency $\nu$.
- **Resonance**: with weak damping, the amplitude is greatest when $\nu = \nu_0$.
- The **resonance curve** shows the amplitude as a function of $\nu$; stronger damping means a lower and wider peak.

## Drugače: Na sliki

All the oscillations in this lesson fit on a single graph. We push a body with a natural frequency of $1\,\mathrm{Hz}$ at resonance for eight seconds, then switch the pushing off.

:::risba graf
opis: The displacement of the body in centimetres against time from 0 to 14 s. From 0 to 8 s we push the body: the amplitude first grows quickly, then settles at almost 10 cm. At 8 s there is a vertical line labelled switched off. After that the amplitude decays and at 14 s it is less than 1 cm. The period is 1 s throughout.
x: 0 .. 14 | 2 | t [s]
y: -14 .. 14 | 5 | x [cm]
f: 10*(1-0,6^x)*sin(6,28319*x) | modra | 0 .. 8
f: 9,83*0,6^(x-8)*sin(6,28319*x) | modra | 8 .. 14
črta: 8; -13 -> 8; 13 | siva črtkano
napis: 3,9; 12,4 | pushing | sredina
napis: 11; 12,4 | switched off, damping | sredina
:::

Read it from left to right:

- **Growth.** In every oscillation, the force supplies more energy than the damping takes away.
- **Balance.** The peaks are equally high: as much energy drains away as flows in.
- **Decay.** There is no more inflow, only the outflow remains.

:::skica nihanje/korito
opis: Three troughs in which the water level is the energy of the oscillation. Growth: more flows in than drains out, and the level rises. Balance: as much flows in as drains out. Decay: the tap is closed and the water only drains away.
:::

The same damping determines both: how high the amplitude grows and how quickly it drops afterwards.

## Drugače: Iz vsakdanjega življenja

Your little brother is sitting on a swing. You push him once and step aside: each swing is a little lower until he stops. This is a damped oscillation. If he drags his feet on the ground, he stops sooner because the damping is stronger.

Now you push him all the time. Each time you push gently, but exactly when he starts moving away from you. The swings grow, although you are just as gentle all along. Your rhythm matches the natural frequency of the swing, and this is resonance.

Try pushing in the wrong rhythm. Sometimes you push him forwards, other times you catch him on the way back and stop him. You try just as hard, but the swing hardly moves.

:::skica nihanje/gugalnica
opis: Interactive sketch. A person pushes a child on a swing with a period of 2.8 s. Pushes in the rhythm of the swing increase its motion; pushes every 1.8 s sometimes increase it and sometimes reduce it.
:::

And why does your brother not fly higher and higher? With higher swings he is faster and the air slows him down more. Sooner or later your push only makes up for what the air and the friction in the hangers take away.

## Drugače: Bolj natančno

The constant ratio $q$ holds when the retarding force is proportional to the velocity. With dry sliding friction, the amplitude decreases by the same **difference** in every oscillation, so the peaks fall along a straight line and the oscillation really does stop after a finite number of oscillations.

In physics, exponential decay is often written with base $e$:

$$x_0(t) = x_0(0) \cdot e^{-t/\tau}$$

Here $\tau$ is the **characteristic time**: in this time the amplitude falls to $\frac{1}{e} \approx 37\,\%$ of the initial one. This is the same law as with the half-life, since $t_{1/2} = \tau \ln 2 \approx 0.69\,\tau$. For the plank, $\tau \approx 1.1\,\mathrm{s}$.

Damping lengthens the period very slightly: for the plank with $q = 0.8$, only by about $0.06\,\%$. With strong damping, the peak of the resonance curve also shifts slightly below $\nu_0$. With weak damping, the difference is too small for you to notice.

## Preveri se

? The graph shows the amplitude of a shelf in a workshop as a function of the frequency at which a drilling machine shakes it. What is the natural frequency of the shelf?
:::risba graf
opis: The resonance curve of the shelf. The horizontal axis is the driving frequency from 0 to 10 Hz, the vertical axis is the amplitude from 0 to 10 mm. The curve starts at 1 mm, reaches its highest peak of 9 mm above 6 Hz and then falls below 1 mm.
x: 0 .. 10 | 1 | ν [Hz]
y: 0 .. 10 | 1 | amplitude [mm]
f: 1/sqrt((1-(x/6)^2)^2+(x/54)^2) | modra debelo | 0 .. 9
:::
= 6 Hz | 0.2
~ 9 | This is the height of the peak, that is, the amplitude in millimetres. You read the frequency on the horizontal axis below the peak.
~ 10 | This is the end of the horizontal axis. The natural frequency is where the amplitude is greatest.
> The amplitude is greatest at resonance, when $\nu = \nu_0$. The peak of the curve lies above $6\,\mathrm{Hz}$.

? The amplitude of a pendulum decreases with every oscillation by $10\,\%$ of its previous value. Estimate after how many oscillations the amplitude will be about half the initial one. Enter a whole number.
= 7 | 6 do 7
~ 5 | You subtracted 10% of the initial amplitude each time. The loss is 10% of the current amplitude each time, so multiply by 0.9.
~ 3 | After three oscillations it is the energy that drops to about half. The question asks about the amplitude.
> You multiply by $0.9$: $0.9^6 \approx 0.53$ and $0.9^7 \approx 0.48$. Half is in between, so the estimates $6$ and $7$ are both accepted.

? A beam oscillates in resonance with a machine that we do not switch off. Why does its amplitude nevertheless not grow without limit?
- Because the force of the machine decreases at resonance.
~ The force of the machine stays the same. Resonance is a consequence of matching frequencies, not of a change in force.
- Because after some time the beam starts to oscillate with its own frequency instead of the frequency of the machine.
~ In forced oscillation, the body keeps the driving frequency, and at resonance the two frequencies are equal anyway.
+ Because at a large enough amplitude, the damping takes away as much energy in each oscillation as the machine supplies.
> The losses grow with a larger amplitude. When they equal the energy supplied, the amplitude settles. With weak damping, this happens only at a very large oscillation, which can damage the beam.

? After five oscillations, a mass on a spring has only $36\,\%$ of its initial energy left. The initial amplitude was $10\,\mathrm{cm}$. What is the amplitude now?
= 6 cm | 0.1
~ 3.6 | You reduced the amplitude in the same ratio as the energy. The energy is proportional to the square of the amplitude, so take the square root of the energy fraction.
~ 1.3 | You squared the energy fraction. The way is the reverse: you get from the energy fraction to the amplitude fraction with a square root.
> $\dfrac{x_5}{x_0} = \sqrt{0.36} = 0.6$, so $x_5 = 0.6 \cdot 10\,\mathrm{cm} = 6\,\mathrm{cm}$.

? A bus is waiting at traffic lights with its engine idling, and the window next to you buzzes loudly. When the driver pulls away and the engine turns faster, the buzzing stops. Which explanation is the best?
- The window is damped, so each of its oscillations dies away after a few seconds.
~ This is true of free oscillation after a single push. As long as the engine is shaking the window, it keeps supplying it with energy.
+ When idling, the frequency of the engine vibrations matches the natural frequency of the window, but at higher revolutions it no longer does.
- A faster engine shakes with a weaker force.
~ Here you assume that a small amplitude means a small force. An equally large force also causes only a small oscillation if its frequency is not close to the natural one.
- The natural frequency of the window changes with the engine speed.
~ The natural frequency is determined by the mass, elasticity and mounting of the window. The engine changes only the driving frequency.
> Resonance occurs at $\nu = \nu_0$. When the engine speeds up, $\nu$ moves away from $\nu_0$ and the amplitude of the window drops sharply.

:::simboli
x_0 | initial amplitude | | m | $x_0(t)$ is the amplitude at time $t$
x_N | amplitude after $N$ oscillations | x_N = x_0\, q^N | m
q | ratio of successive amplitudes | q = \frac{x_1}{x_0} | – | a number between 0 and 1
N | number of oscillations | | –
t | time | | s
t_{1/2} | half-life of the amplitude | t_{1/2} = \tau \ln 2 | s
\tau | characteristic time of damping | | s | the amplitude falls to $\frac{1}{e}$
e | Euler's number | | – | $e \approx 2.718$
W_0 | initial energy of oscillation | W_0 = \frac{1}{2} k x_0^2 | J
W_N | energy after $N$ oscillations | W_N = W_0 \left(\frac{x_N}{x_0}\right)^2 | J
\nu | driving frequency | | Hz | the external force acts with this frequency
\nu_0 | natural frequency | \nu_0 = \frac{1}{t_0} | Hz | the frequency of a body left to itself
\nu_1 | natural frequency of the footbridge before reinforcement | | Hz
\nu_2 | natural frequency of the footbridge after reinforcement | | Hz
t_0 | natural period | t_0 = \frac{1}{\nu_0} | s
k | stiffness | | N/m | for a spring this is the spring constant
k_1 | stiffness of the footbridge before reinforcement | | N/m
k_2 | stiffness of the footbridge after reinforcement | | N/m
m | mass of the oscillating body | | kg
l | length of the rope | | m
l_1 | length of the rope before shortening | | m
l_2 | length of the rope after shortening | | m
g | acceleration due to gravity | | m/s^2
:::

<<RACUN
vrednost: 10*0.8^3 | 5.1
vrednost: 0.8^6 | 0.26
vrednost: 0.25*ln(0.5)/ln(0.8) | 0.78
vrednost: 2*0.25*ln(0.5)/ln(0.8) | 1.55
vrednost: -0.25/ln(0.8) | 1.1
vrednost: 100*(1/2)^6 | 1.6
vrednost: 100-100*0.9^2 | 19
vrednost: sqrt(40/1)/(2*pi) | 1.01
vrednost: sqrt(40/2)/(2*pi) | 0.71
vrednost: 40*0.7^3 | 13.72
vrednost: 0.7^6 | 0.12
vrednost: 1500/60 | 25
vrednost: sqrt(160000/40)/(2*pi) | 10.1
vrednost: 10.1*60 | 606
vrednost: 12/6 | 2
vrednost: (3/2)^2 | 2.25
vrednost: 2*pi*sqrt(36/9.81) | 12.0
vrednost: 2*pi*sqrt(16/9.81) | 8.0
vrednost: 0.9^10 | 0.35
vrednost: 0.9^6 | 0.53
vrednost: 0.9^7 | 0.48
vrednost: 10*sqrt(0.36) | 6
>>
