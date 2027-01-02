---
izvirnik: f4558b547c06
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In 1820 Ørsted showed that an electric current deflects a compass needle: a current creates a magnetic field. Physicists immediately asked the reverse. Can a magnetic field create a current? In 1831 Michael Faraday actually measured this. He wound two coils on an iron ring. When he switched the current in the first on or off, the pointer of the galvanometer on the second moved for an instant. While a steady current was flowing in the first, the pointer stood at zero.

So the decisive thing was not the size of the field but its **change**. From this observation grew the generator, the transformer, the induction meter, the flow meter and every small search coil with which we measure magnetic fields in the laboratory today. Once you understand this law, you can calculate the voltage at the terminals of a search coil, the braking force of eddy currents and the voltage that a cable carrying a large current induces in a neighbouring conductor.

## Razlaga

### First, an example

A square coil has $N = 50$ turns with a side of $4\,\mathrm{cm}$. It lies perpendicular to the uniform magnetic field of an electromagnet. The flux density increases uniformly from $0$ to $0.30\,\mathrm{T}$ in $20\,\mathrm{ms}$. All this time a voltmeter at the terminals of the coil shows a constant voltage. How large is it?

Measured data from the laboratory show a pattern. The voltage doubles if we double the number of turns, the area or the change in flux density. And it halves if we make the change in twice the time. The voltage is therefore proportional to $N \cdot A \cdot \Delta B / \Delta t$:

1. Area of one turn: $A = 0.04 \cdot 0.04 = 0.0016\,\mathrm{m^2}$.
2. Change in the total flux through all the turns: $N A \Delta B = 50 \cdot 0.0016 \cdot 0.30 = 0.024\,\mathrm{Wb}$.
3. Voltage: $0.024\,\mathrm{Wb} / 0.020\,\mathrm{s} = 1.2\,\mathrm{V}$.

If the coil and the voltmeter are connected in a closed circuit with a resistance of $20\,\mathrm{\Omega}$, a current of $1.2 / 20 = 0.06\,\mathrm{A}$ flows. The energy for the heat in the resistor must be supplied by the electromagnet that changes the field. Now let us generalise this calculation.

### Magnetic flux

**Definition.** The magnetic flux through a surface $A$ is

$$\Phi = \int_A \vec B \cdot \mathrm{d}\vec A$$

The unit is the weber, $1\,\mathrm{Wb} = 1\,\mathrm{V\,s}$. We choose the direction of the vector $\mathrm{d}\vec A$ (the normal) ourselves. In doing so we also choose the positive direction of travel around the edge of the surface: the direction of travel and the normal are connected by the **right-hand rule** (fingers in the direction of travel, the thumb shows the normal). In a uniform field and on a flat surface $\Phi = B A \cos\alpha$, where $\alpha$ is the angle between $\vec B$ and the normal.

**Definition.** If $N$ turns enclose the same flux $\Phi$, the **flux linkage** of the coil is $\Psi = N\Phi$. When the fluxes through the turns differ, $\Psi$ is their sum.

### The law and the rule about direction

**Theorem (Faraday's law of induction).** If the flux linkage through a closed loop changes with time, a voltage is induced in the loop

$$u_i = -\frac{\mathrm{d}\Psi}{\mathrm{d}t}$$

The voltage $u_i$ counts as positive in the direction of travel that is connected with the normal by the right-hand rule. The law holds regardless of *why* the flux changes: what changes may be the flux density, the area of the loop or the angle between them.

The minus sign in the law is **Lenz's law**: the induced current flows in such a way that its magnetic field opposes the *change* in flux that caused it. It does not oppose the field itself. If the flux increases, the induced current creates a field in the opposite direction. If the flux decreases, the induced current tries to maintain it.

:::premisli
We push a magnet, north pole first, towards a copper ring. Does the ring “defend itself” against the magnet or attract it? What happens when we pull the magnet away?
---
As the magnet approaches, the flux through the ring increases, so the induced current creates a field pointing towards the magnet: the ring has a north pole on the magnet's side and repels it. As the magnet moves away, the flux decreases and the induced current tries to maintain it, so the ring reverses its pole and attracts the magnet. In both cases the force opposes the motion.
:::

**Why exactly a minus.** Suppose the sign were plus. The induced current would then reinforce the change in flux, this would induce an even larger current, and so on. From a small disturbance an arbitrarily large energy would arise without any work. The law of conservation of energy forbids this. Lenz's law is therefore a consequence of conservation of energy, not an additional assumption.

### Motional electromotive force

Let us take a straight rod of length $l$ moving with velocity $\vec v$ in a uniform field $\vec B$; the rod, $\vec v$ and $\vec B$ are mutually perpendicular. The Lorentz force $\vec F = q\,\vec v \times \vec B$ acts on every free electron. Electrons accumulate at one end until the electric field balances the magnetic force. There is then a voltage between the ends.

**Derivation.** The work of the magnetic force on a charge $q$ along the rod is $q v B l$. The work per unit charge is the voltage:

$$u_i = B l v$$

We get the same from Faraday's law. If the rod slides along two rails that are connected at the end, the area of the loop increases by $l v\,\mathrm{d}t$ in the time $\mathrm{d}t$. The flux increases by $B l v\,\mathrm{d}t$, so $\left|\mathrm{d}\Phi/\mathrm{d}t\right| = B l v$. The two explanations, with the Lorentz force and with the change in flux, agree.

### A rotating coil

A coil with $N$ turns and area $A$ rotates in a uniform field $B$ with angular velocity $\omega$ about an axis perpendicular to the field. The angle between the normal and the field is $\alpha = \omega t$, and the flux linkage is $\Psi = N B A \cos\omega t$. Differentiating gives

$$u_i = N B A \omega \sin\omega t$$

This is an alternating voltage with amplitude $\hat u = N B A \omega$ and r.m.s. value $\hat u / \sqrt 2$. AC generators work on this principle (in large ones the magnetic field rotates and the coils are at rest, but the change in flux is the same).

:::premisli
At which angle between the normal of the coil and the field is the induced voltage greatest: when the flux is greatest or when it is zero? Why?
---
When the flux is zero (the plane of the coil is parallel to the field, $\alpha = 90^\circ$). The voltage does not depend on the flux but on the rate at which it changes, and this is greatest where the cosine crosses zero.
:::

### A coil next to a conductor

Near a long straight conductor carrying a current $i$ the flux density at a distance $r$ is $B = \mu_0 i / (2\pi r)$ (lesson The magnetic field of a current). A rectangular loop with a side $b$ parallel to the conductor lies between the distances $r_1$ and $r_2$. The field is not uniform, so we add up the flux over strips of width $\mathrm{d}r$:

$$\Phi = \frac{\mu_0 i b}{2\pi} \ln\frac{r_2}{r_1}$$

Sketch (view from above, the current flows upwards):

:::risba skica
opis: View from above. On the left is a long straight conductor with the current i flowing upwards. To the right of it lies a rectangular loop: its nearer side is at a distance r₁ from the conductor, the farther one at r₂, and the side of length b is parallel to the conductor. The crosses in the loop show that the field B points into the loop (into the page).
območje: 0; 0 .. 9,5; 7
puščica: 1; 0,4 -> 1; 6,6 | i | levo | debelo
pravokotnik: 3; 2,6 .. 6; 5,8 | modra
napis: 4; 5 | × | sredina
napis: 5; 5 | × | sredina
napis: 4; 3,4 | × | sredina
napis: 5; 3,4 | × | sredina
napis: 4,5; 4,2 | B into the loop | sredina
napis: 6,2; 4,2 | b | desno
črta: 3; 2,6 -> 3; 1,5 | črtkano siva
črta: 6; 2,6 -> 6; 0,7 | črtkano siva
puščica: 1; 1,8 -> 3; 1,8 | r_1 | nad
puščica: 1; 1 -> 6; 1 | r_2 | pod
:::

When the current $i$ changes, a voltage proportional to $\mathrm{d}i/\mathrm{d}t$ is induced in the loop. This is the basis of crosstalk between cables and of current-measuring coils.

## Rešeni primeri

### Example 1 (easier)

A search coil with $200$ turns and an area of $1.5\,\mathrm{cm^2}$ is tilted so that its normal makes an angle of $60^\circ$ with the field. The flux density increases uniformly from $0.10\,\mathrm{T}$ to $0.50\,\mathrm{T}$ in $40\,\mathrm{ms}$. What voltage is induced?

**Podatki:** $N = 200$, $A = 1.5\,\mathrm{cm^2} = 1.5 \cdot 10^{-4}\,\mathrm{m^2}$, $\alpha = 60^\circ$, $B_1 = 0.10\,\mathrm{T}$, $B_2 = 0.50\,\mathrm{T}$, $\Delta t = 40\,\mathrm{ms}$
**Iščemo:** the magnitude of the induced voltage $\lvert u_i \rvert$

:::formula
$\Psi = N B A \cos\alpha$, $\lvert u_i \rvert = \dfrac{\Delta \Psi}{\Delta t}$ (for a uniform change)
:::

**Rešitev:**

1. Flux linkage at the start: $\Psi_1 = 200 \cdot 0.10 \cdot 1.5 \cdot 10^{-4} \cdot 0.5 = 0.0015\,\mathrm{Wb}$.
2. At the end: $\Psi_2 = 200 \cdot 0.50 \cdot 1.5 \cdot 10^{-4} \cdot 0.5 = 0.0075\,\mathrm{Wb}$.
3. The change is $\Delta\Psi = 0.0060\,\mathrm{Wb}$, because only the flux density changes; the area and the angle stay the same.
4. The change is uniform, so the voltage is the same all the time: $0.0060 / 0.040 = 0.15$, that is $\lvert u_i \rvert = 0.15\,\mathrm{V}$.
5. Answer: a voltage of $0.15\,\mathrm{V}$ is induced. In a perpendicular position it would be twice as large, because $\cos 60^\circ = 0.5$.

### Example 2: the flux from a measurement record

A student quickly pulls a search coil ($200$ turns, $A = 1.0\,\mathrm{cm^2}$) out of the gap of a strong magnet to a distant place where the field is negligible. A data acquisition card records the voltage every $2\,\mathrm{ms}$:

- $t = 0$: $0\,\mathrm{V}$; $t = 2\,\mathrm{ms}$: $0.6\,\mathrm{V}$; $t = 4\,\mathrm{ms}$: $1.0\,\mathrm{V}$
- $t = 6\,\mathrm{ms}$: $0.8\,\mathrm{V}$; $t = 8\,\mathrm{ms}$: $0.4\,\mathrm{V}$; $t = 10\,\mathrm{ms}$: $0\,\mathrm{V}$

What was the flux density in the gap? The normal of the coil was parallel to the field.

**Podatki:** $N = 200$, $A = 1.0 \cdot 10^{-4}\,\mathrm{m^2}$, step $h = 2\,\mathrm{ms}$, the voltage samples above, final flux density $B_2 = 0$
**Iščemo:** the flux density $B_1$ in the gap

:::formula
$\Psi_1 - \Psi_2 = \int u_i\,\mathrm{d}t \approx h\left(\tfrac{u_0}{2} + u_1 + \dots + u_{n-1} + \tfrac{u_n}{2}\right)$ (trapezium rule), $B_1 = \dfrac{\Psi_1 - \Psi_2}{N A}$
:::

**Rešitev:**

1. In magnitude the voltage is the derivative of the flux linkage, so the decrease in flux from $\Psi_1$ to $\Psi_2 = 0$ is the area under the voltage curve. We do not need the speed at which the coil was pulled.
2. The end samples are zero, so the sum of the inner ones remains: $0.6 + 1.0 + 0.8 + 0.4 = 2.8\,\mathrm{V}$.
3. Integral: $\Psi_1 - \Psi_2 \approx 0.002 \cdot 2.8 = 0.0056\,\mathrm{Wb}$.
4. Flux density: $B_1 = \dfrac{0.0056}{200 \cdot 1.0 \cdot 10^{-4}} = 0.28\,\mathrm{T}$.
5. Answer: in the gap there was approximately $0.28\,\mathrm{T}$. The fluxmeter is based on this: an integrator of the voltage of a search coil.

### Example 3 (harder): a loop next to a cable

The current in a long straight cable increases uniformly from $0$ to $100\,\mathrm{A}$ in $5\,\mathrm{ms}$. A rectangular coil with $10$ turns lies in the same plane as the cable. Its two sides of length $20\,\mathrm{cm}$ are parallel to the cable, at distances of $2\,\mathrm{cm}$ and $10\,\mathrm{cm}$. The resistance of the coil is $0.5\,\mathrm{\Omega}$, and its terminals are short-circuited. Calculate the induced voltage and current and find the direction of the current.

**Podatki:** $\Delta i = 100\,\mathrm{A}$, $\Delta t = 5\,\mathrm{ms}$, $N = 10$, $b = 0.20\,\mathrm{m}$, $r_1 = 0.02\,\mathrm{m}$, $r_2 = 0.10\,\mathrm{m}$, $R = 0.5\,\mathrm{\Omega}$, $\mu_0 = 4\pi \cdot 10^{-7}\,\mathrm{V\,s/(A\,m)}$
**Iščemo:** $\lvert u_i \rvert$, the current $i_z$ in the loop and its direction

:::formula
$\Psi = N\dfrac{\mu_0 i b}{2\pi} \ln\dfrac{r_2}{r_1}$, $\lvert u_i \rvert = \left|\dfrac{\mathrm{d}\Psi}{\mathrm{d}t}\right|$, $i_z = \dfrac{u_i}{R}$
:::

**Rešitev:**

1. Ratio of the distances: $r_2 / r_1 = 5$, $\ln 5 \approx 1.609$.
2. Flux through one turn at the final current: $\Phi = 2 \cdot 10^{-7} \cdot 100 \cdot 0.20 \cdot 1.609 \approx 6.44 \cdot 10^{-6}\,\mathrm{Wb}$ (because $\mu_0 / (2\pi) = 2 \cdot 10^{-7}\,\mathrm{V\,s/(A\,m)}$).
3. Flux linkage: $\Psi = 10 \cdot 6.44 \cdot 10^{-6} = 6.44 \cdot 10^{-5}\,\mathrm{Wb}$.
4. The current increases uniformly, so the voltage is constant: $\lvert u_i \rvert = 6.44 \cdot 10^{-5} / 0.005 \approx 0.0129\,\mathrm{V} = 12.9\,\mathrm{mV}$.
5. Current in the loop: $i_z = 0.0129 / 0.5 \approx 0.0258\,\mathrm{A} = 25.8\,\mathrm{mA}$.
6. Direction: on the loop's side the field of the cable points into the loop (see the sketch). The flux increases, so the induced current creates a field out of the loop. This means that in the near side it flows *opposite* to the current in the cable. Opposite currents repel: the loop is pushed away, to where the flux is smaller, just as Lenz's law requires.
7. Answer: $12.9\,\mathrm{mV}$ is induced and $25.8\,\mathrm{mA}$ flows; in the side next to the cable in the opposite direction to the current in the cable.

### Example 4 – your turn

A generator in a laboratory has a coil with $100$ turns and an area of $0.020\,\mathrm{m^2}$ that rotates at $1500$ revolutions per minute in a uniform field of $0.25\,\mathrm{T}$. What are the amplitude and the r.m.s. value of the induced voltage?

**Podatki:** $N = 100$, $A = 0.020\,\mathrm{m^2}$, $n = 1500\,\mathrm{min^{-1}}$, $B = 0.25\,\mathrm{T}$
**Iščemo:** $\hat u$ and $U$

:::formula
$\omega = 2\pi n$, $\hat u = N B A \omega$, $U = \dfrac{\hat u}{\sqrt 2}$
:::

**Rešitev:**

1. We convert the revolutions to seconds: $n = 1500 / 60 = 25\,\mathrm{s^{-1}}$.
2. Angular velocity: $\omega = 2\pi \cdot 25 \approx 157.1\,\mathrm{s^{-1}}$.
3. Now calculate the amplitude and the r.m.s. value.

:::premisli
What are $\hat u$ and $U$?
---
$\hat u = 100 \cdot 0.25 \cdot 0.020 \cdot 157.1 \approx 78.5\,\mathrm{V}$, $U = 78.5 / \sqrt 2 \approx 55.5\,\mathrm{V}$.
:::

## Pogoste napake

- **“A strong field induces a large voltage.”** A coil at rest in a constant field of $1\,\mathrm{T}$ has no induced voltage. What is decisive is the rate of change of the flux linkage, not the size of the field.
- **Lenz's law as “it opposes the field”.** The induced current does not oppose the field but the change in flux. When the flux is decreasing, the induced current even strengthens the field.
- **Forgetting the number of turns or the angle.** The flux through one turn is $BA\cos\alpha$, the flux linkage $N$ times greater. If you forget $N$, the result is wrong by a factor of $N$.
- **Taking the flux density near a conductor as constant.** For a loop next to a cable you must not take $B$ in the middle of the loop and multiply it by the area. The field falls as $1/r$, which is where the logarithm comes from.
- **Flux from a measurement without the integral.** In Example 2 the greatest value of the voltage times the time is not enough. The change in flux linkage is the area under the curve $u(t)$.

## Povzetek

- The magnetic flux is $\Phi = \int \vec B \cdot \mathrm{d}\vec A$ ($BA\cos\alpha$ in a uniform field), unit $\mathrm{Wb} = \mathrm{V\,s}$; the flux linkage of a coil is $\Psi = N\Phi$.
- Faraday's law: $u_i = -\mathrm{d}\Psi/\mathrm{d}t$; the direction of travel and the normal are connected by the right-hand rule.
- Lenz's law (the minus): the induced current opposes the change in flux; it follows from conservation of energy.
- Motional voltage of a rod: $u_i = Blv$; we derive it from the Lorentz force or from the change in area.
- Rotating coil: $u_i = NBA\omega\sin\omega t$, amplitude $NBA\omega$.
- From a voltage record we obtain the flux by integration (fluxmeter).

## Za izpit

You must be able to state:

- the definitions of magnetic flux and flux linkage and the convention on the direction of the normal and of travel;
- Faraday's law with its sign, and Lenz's law, and why the sign follows from conservation of energy;
- the derivation of the motional voltage $u_i = Blv$ from the Lorentz force and from the change in flux;
- the derivation of the voltage of a rotating coil $u_i = NBA\omega\sin\omega t$;
- the flux through a rectangular loop next to a straight conductor and, from it, the induced voltage.

### Task 1

A long straight conductor carries a constant current of $200\,\mathrm{A}$. In the same plane is a rectangular coil with $50$ turns and a resistance of $2\,\mathrm{\Omega}$. The sides of length $b = 0.30\,\mathrm{m}$ are parallel to the conductor, and the width of the coil is $a = 0.10\,\mathrm{m}$. We move the coil away from the conductor at a constant speed of $5\,\mathrm{m/s}$. (a) What voltage is induced at the moment when the near side is $x = 5\,\mathrm{cm}$ from the conductor? Calculate it in two ways. (b) What are the current and the force with which we must pull the coil? Show that the mechanical power equals the thermal power. (c) What is the voltage when $x = 15\,\mathrm{cm}$?

**Rešitev:**

1. Field at the near side: $B_1 = 2 \cdot 10^{-7} \cdot 200 / 0.05 = 8.0 \cdot 10^{-4}\,\mathrm{T}$; at the far side ($0.15\,\mathrm{m}$): $B_2 = 2 \cdot 10^{-7} \cdot 200 / 0.15 \approx 2.67 \cdot 10^{-4}\,\mathrm{T}$.
2. Motional voltage of the near side: $N B_1 b v = 50 \cdot 8.0 \cdot 10^{-4} \cdot 0.30 \cdot 5 = 0.060\,\mathrm{V}$; of the far side: $50 \cdot 2.67 \cdot 10^{-4} \cdot 0.30 \cdot 5 \approx 0.020\,\mathrm{V}$.
3. In the loop the voltages of the two sides act against each other (both sides move in the same direction), so $u_i = 0.060 - 0.020 = 0.040\,\mathrm{V}$. The sides perpendicular to the conductor do not contribute to the voltage, because for them $\vec v$ is parallel to the rod.
4. Second way: $\Psi(x) = N \dfrac{\mu_0 I b}{2\pi} \ln\dfrac{x + a}{x}$. The derivative with respect to time is $\dfrac{\mathrm{d}\Psi}{\mathrm{d}t} = N\dfrac{\mu_0 I b}{2\pi}\left(\dfrac{1}{x + a} - \dfrac{1}{x}\right) v$.
5. The numbers: $50 \cdot 2 \cdot 10^{-7} \cdot 200 \cdot 0.30 \cdot (6.667 - 20) \cdot 5 \approx -0.040\,\mathrm{V}$, that is $\lvert u_i \rvert = 0.040\,\mathrm{V}$, the same as above.
6. Current: $i_z = 0.040 / 2 = 0.020\,\mathrm{A}$. The flux decreases, so in the near side the current flows in the same direction as in the conductor, which attracts it; the far side is repelled.
7. Resultant force: $F = N i_z b (B_1 - B_2) = 50 \cdot 0.020 \cdot 0.30 \cdot 5.33 \cdot 10^{-4} \approx 1.6 \cdot 10^{-4}\,\mathrm{N}$, directed towards the conductor. This is the force with which we must pull.
8. Powers: $F v = 1.6 \cdot 10^{-4} \cdot 5 = 8.0 \cdot 10^{-4}\,\mathrm{W}$ and $u_i i_z = 0.040 \cdot 0.020 = 8.0 \cdot 10^{-4}\,\mathrm{W}$. The work put in is converted entirely into heat.
9. (c) At $x = 0.15\,\mathrm{m}$: $\dfrac{1}{0.15} - \dfrac{1}{0.25} \approx 2.667\,\mathrm{m^{-1}}$ instead of $13.33\,\mathrm{m^{-1}}$, so the voltage is $5$ times smaller, $0.0080\,\mathrm{V}$.
10. Answer: (a) $40\,\mathrm{mV}$; (b) $20\,\mathrm{mA}$, force $0.16\,\mathrm{mN}$, both powers $0.80\,\mathrm{mW}$; (c) $8.0\,\mathrm{mV}$.

### Task 2

State Faraday's law of induction precisely, with the sign convention. For a rod sliding along two connected rails in a uniform field, derive the induced voltage from the Lorentz force and show that it agrees with Faraday's law. Justify why Lenz's law follows from conservation of energy.

**Rešitev:**

1. The law: in a closed loop $u_i = -\mathrm{d}\Psi/\mathrm{d}t$ is induced. The positive direction of $u_i$ is the direction of travel connected with the chosen normal of the surface by the right-hand rule.
2. The Lorentz force on a free charge in the rod is $q v B$ along the rod. Its work over the path $l$ is $q v B l$. The work per unit charge is the voltage $u_i = Blv$.
3. In the time $\mathrm{d}t$ the area of the loop changes by $\mathrm{d}A = l v\,\mathrm{d}t$ and the flux by $\mathrm{d}\Phi = B l v\,\mathrm{d}t$. From the law: $\lvert u_i \rvert = Blv$. The results agree.
4. Conservation of energy: a current $i = u_i/R$ in the rod experiences the force $F = i l B$. With the minus, the force brakes the rod, so we must pull with the power $F v = i Blv = u_i i$, which is the thermal power of the resistor. With the plus, the force would accelerate the rod, the speed and current would grow without any work being put in, and energy would arise out of nothing.
5. Conclusion: the minus (Lenz's law) is the only sign consistent with conservation of energy.

## Drugače: Z analogijo

Lenz's law is electrical **inertia**. A body resists a change in velocity, not the velocity itself. A loop similarly resists a change in flux, not the flux itself. When the flux increases, it “brakes”; when it decreases, it “pushes forwards”.

A second analogy is **viscous friction**. For a rod on rails the braking force is $F = B^2 l^2 v / R$, that is, proportional to the speed, like the force in an oil damper. A smaller resistance $R$ means “thicker oil” and stronger braking. That is why a copper plate between the poles of a magnet swings only a few times, whereas one cut into strips swings for a long time: the cuts increase the resistance of the paths of the eddy currents.

## Drugače: Uporaba v stroki

- **Electromagnetic flow meter.** A conducting liquid flows with speed $v$ through a pipe of diameter $d$ in a field $B$. Two electrodes on the wall measure $u = B d v$. The meter has no moving parts and does not obstruct the flow, so it is used in water supply systems and in the food industry.
- **Rogowski coil.** A toroidal coil without an iron core encloses a conductor. The voltage is proportional to $\mathrm{d}i/\mathrm{d}t$; an integrator gives the current. It can also measure currents of several kiloamperes, because it has no core that could saturate.
- **Eddy currents.** The cores of transformers and motors are made of thin insulated sheets so that the eddy current loops are short and the losses small. Induction hobs and the brakes of trains and lifts make deliberate use of eddy currents.
- **Non-destructive testing.** A probe with an alternating coil induces eddy currents in a metal. A crack diverts them, which changes the impedance of the probe. Aircraft parts and heat exchanger tubes are inspected in this way.

## Drugače: Bolj natančno

For a loop at rest the law can be written with the electric field:

$$\oint_C \vec E \cdot \mathrm{d}\vec l = -\int_A \frac{\partial \vec B}{\partial t} \cdot \mathrm{d}\vec A$$

This is one of Maxwell's equations. It says something surprising: a changing magnetic field creates an electric field whose line integral around a closed path is not zero. Such a field is not a potential field. The voltage between two points therefore depends on the path. Two voltmeters connected to the same two points, but with their wires on different sides of the changing flux, show different values.

For moving loops it holds more generally that the induced voltage is the sum of two parts: the integral of $(\vec v \times \vec B) \cdot \mathrm{d}\vec l$ along the moving parts (the motional part) and $-\int \partial\vec B/\partial t \cdot \mathrm{d}\vec A$ (the transformer part). For thin wires the sum equals $-\mathrm{d}\Psi/\mathrm{d}t$. For extended conductors, for example a Faraday disc rotating in a field, we must use the Lorentz force directly, because the “loop” cannot be defined uniquely.

## Preveri se

? Which case is the odd one out, because NO voltage is induced in the coil?
- The coil rotates in a constant uniform field.
~ During rotation the angle between the normal and the field changes, so the flux changes too.
- We bring a magnet closer to the coil.
~ The flux density in the coil increases, and with it the flux.
+ The coil is at rest in a strong constant field.
- The current in a neighbouring coil increases.
~ An increasing current also changes the flux through the neighbouring coil; this is how a transformer works.
> The induced voltage is proportional to the rate of change of the flux. For a coil at rest in a constant field this is zero, regardless of the size of the field.

? A coil has $100$ turns with an area of $10\,\mathrm{cm^2}$ perpendicular to the field. The flux density falls uniformly from $0.5\,\mathrm{T}$ to $0$ in $0.1\,\mathrm{s}$. What is the induced voltage?
- $5\,\mathrm{mV}$
~ This is the voltage of one turn. The number of turns has been forgotten.
+ $0.5\,\mathrm{V}$
- $50\,\mathrm{V}$
~ The area has been converted like a length, with a factor of $10^{-2}$: $10\,\mathrm{cm^2} = 10^{-3}\,\mathrm{m^2}$, not $10^{-1}\,\mathrm{m^2}$.
- $0$, because the final field is zero
~ What is decisive is the change in flux, not the final value of the field.
> $\lvert u_i \rvert = 100 \cdot 10^{-3} \cdot 0.5 / 0.1 = 0.5\,\mathrm{V}$.

? We place an aluminium ring on the iron core of a coil. When we switch on an alternating current in the coil, the ring jumps upwards. Why?
- Aluminium is ferromagnetic and the coil attracts it.
~ Aluminium is not ferromagnetic. Attraction would pull the ring down towards the coil, not upwards.
+ The induced current in the ring creates a field that opposes the change in flux, so the ring and the coil repel each other.
- The current in the coil heats the ring and the hot air lifts it.
~ Heating is too slow and too weak for a sudden jump at the moment of switching on.
> By Lenz's law the current in the ring flows opposite to the current in the coil; opposite currents repel.

? A circular coil with $100$ turns has a radius of $2\,\mathrm{cm}$. The field through it, perpendicular to it, increases from $0$ to $0.2\,\mathrm{T}$ in $10\,\mathrm{ms}$. Solution: “1. $A = \pi d^2 = \pi \cdot 0.04^2 \approx 5.03 \cdot 10^{-3}\,\mathrm{m^2}$. 2. $\Delta\Psi = 100 \cdot 5.03 \cdot 10^{-3} \cdot 0.2 \approx 0.10\,\mathrm{Wb}$. 3. $u_i = 0.10 / 0.01 \approx 10\,\mathrm{V}$.” Which step is wrong?
+ Step 1: the area is $\pi r^2 \approx 1.26 \cdot 10^{-3}\,\mathrm{m^2}$, so the correct result is $u_i \approx 2.5\,\mathrm{V}$.
- Step 2: the flux should be without the factor $100$.
~ The flux linkage of a coil is $N\Phi$, so the factor $100$ belongs there.
- Step 3: the voltage would be $0.10 \cdot 0.01\,\mathrm{V}$.
~ The voltage is the change in flux *divided* by the time, not multiplied by it.
- All the steps are correct.
~ The area of a circle is $\pi r^2$ or $\pi d^2/4$, not $\pi d^2$; the mistake gives a voltage four times too large.
> $A = \pi \cdot 0.02^2 \approx 1.257 \cdot 10^{-3}\,\mathrm{m^2}$, $u_i = 100 \cdot 1.257 \cdot 10^{-3} \cdot 0.2 / 0.01 \approx 2.51\,\mathrm{V}$.

? An electromagnetic flow meter has a pipe with a diameter of $10\,\mathrm{cm}$ and a field of $0.010\,\mathrm{T}$. Water flows with a mean speed of $2\,\mathrm{m/s}$. What voltage do the electrodes measure?
- $0.2\,\mathrm{V}$
~ The diameter was substituted in centimetres: $0.010 \cdot 10 \cdot 2 = 0.2$. Convert before calculating: $d = 0.10\,\mathrm{m}$.
+ $2\,\mathrm{mV}$
- $0$, because water is not a metal
~ Tap water contains ions and is sufficiently conducting. The voltage is induced because of the motion of charges in the field.
- $20\,\mathrm{mV}$
~ This is $Bv = 0.010 \cdot 2 = 0.02\,\mathrm{V}$: the diameter has been forgotten. The length of the “rod” between the electrodes is the whole diameter $d$.
> The liquid between the electrodes is like a rod of length $d = 0.10\,\mathrm{m}$: $u = Bdv = 0.010 \cdot 0.10 \cdot 2 = 0.002\,\mathrm{V}$.

:::simboli
\Phi | magnetic flux | \Phi = B A \cos\alpha | Wb | in a uniform field
\Psi | flux linkage | \Psi = N \Phi | Wb
u_i | induced voltage | u_i = -\frac{\mathrm{d}\Psi}{\mathrm{d}t} | V
\hat u | amplitude of the induced voltage | \hat u = N B A \omega | V
U | r.m.s. value of the voltage | U = \frac{\hat u}{\sqrt 2} | V
N | number of turns | | –
B | magnetic flux density | | T
A | area of a turn | | m^2
\alpha | angle between the normal and the field | | rad
l | length of the rod | | m
v | speed | | m/s
\omega | angular velocity of rotation | \omega = 2\pi n | s^{-1}
n | rotational frequency | | s^{-1} | revolutions per second
i | current in the conductor | | A
i_z | current in the loop | i_z = \frac{u_i}{R} | A
R | resistance of the loop | | \Omega
b | length of the side next to the conductor | | m
r_1, r_2 | distances of the sides from the conductor | | m
\mu_0 | permeability of free space | | V\,s/(A\,m) | $4\pi \cdot 10^{-7}$
E | electric field strength | | V/m
t | time | | s
h | time step of the measurement | | s
u_0, u_1, u_{n-1}, u_n | measured voltage samples | | V | every $h$ seconds
C | closed path (the edge of the surface $A$) | | | direction of travel by the right-hand rule
:::
