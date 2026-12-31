---
izvirnik: 44356419432e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a heating plant two identical pumps stand side by side, each on its own spring mounts. A short piece of pipe connects them. Both are switched off. A maintenance worker jerks pump A out of position and releases it. What will pump B do, which nobody has touched?

Before you read on, make a prediction. Then try it at home: hang two pendulums of equal length on a horizontally stretched string and set only one of them swinging.

Something unusual happens. Pump A oscillates less and less, and after just over half a second it almost stops, although there is almost no friction. At that moment B is oscillating at full strength. Then the motion returns to A. A sensor on the housing reveals another surprise: two frequencies instead of one, $7.96\,\mathrm{Hz}$ and $8.75\,\mathrm{Hz}$. The pumps are identical, so where do two come from? (The example is invented; the numbers are calculated from the data in the explanation.)

The same question is asked by the designer of a press who is looking for dangerous rotational speeds, and by the physicist who reads the vibrations of a molecule from its spectrum.

## Razlaga

### Three ways to start

Each pump has mass $m = 400\,\mathrm{kg}$ and springs with a total spring constant $k = 1.00\,\mathrm{MN/m}$. The pipe acts as a spring with constant $k_v = 0.105\,\mathrm{MN/m}$. We measure the displacements $x_A$ and $x_B$ from the equilibrium positions; the motion is horizontal and we neglect damping.

:::risba skica
opis: Two equal masses A and B in a row between walls. Each is connected to the wall on its own side by a spring k, and a spring k with the subscript v connects them to each other. The displacements of the pumps are positive to the right.
območje: 0; 0 .. 330; 115
črta: 5; 15 -> 5; 85 | debelo
črta: 325; 15 -> 325; 85 | debelo
črta: 5; 45 -> 15; 45 -> 20; 55 -> 30; 35 -> 40; 55 -> 50; 35 -> 55; 45 -> 65; 45
pravokotnik: 65; 20 .. 125; 70 | modra
napis: 95; 45 | A | sredina
črta: 125; 45 -> 140; 45 -> 145; 55 -> 155; 35 -> 165; 55 -> 175; 35 -> 185; 55 -> 190; 45 -> 205; 45
pravokotnik: 205; 20 .. 265; 70 | oranžna
napis: 235; 45 | B | sredina
črta: 265; 45 -> 275; 45 -> 280; 55 -> 290; 35 -> 300; 55 -> 310; 35 -> 315; 45 -> 325; 45
napis: 35; 72 | k | sredina
napis: 165; 72 | k_v | sredina
napis: 295; 72 | k | sredina
puščica: 75; 84 -> 118; 84
napis: 95; 100 | x_A | sredina
puščica: 215; 84 -> 258; 84
napis: 235; 100 | x_B | sredina
:::

Newton's law for each mass separately:

$$m\ddot x_A = -kx_A - k_v(x_A - x_B)$$

$$m\ddot x_B = -kx_B - k_v(x_B - x_A)$$

The equations are **coupled**: both displacements appear in each of them. Let us try three starting points, each time releasing without velocity.

**Both the same, $x_A = x_B$.** The distance between the pumps does not change and the pipe is not deformed. It is as if it were not there: $m\ddot x_A = -kx_A$. Both oscillate in step with angular frequency $\omega_1 = \sqrt{k/m} = 50\,\mathrm{s^{-1}}$.

**Both opposite, $x_B = -x_A$.** The pipe is deformed by twice the displacement, so $m\ddot x_A = -(k + 2k_v)x_A$. Both oscillate at $\omega_2 = \sqrt{(k + 2k_v)/m} = 55\,\mathrm{s^{-1}}$, always in opposite directions.

**Only A, $x_A = x_0$, $x_B = 0$.** This is exactly half of the first start and half of the second. The equations are linear, so the solutions add up:

$$x_A = \frac{x_0}{2}\left(\cos\omega_1t + \cos\omega_2t\right)$$

$$x_B = \frac{x_0}{2}\left(\cos\omega_1t - \cos\omega_2t\right)$$

The first two starts have a common property: *the ratio of the displacements stays the same all the time and everything oscillates at one frequency*. The third does not have it. In it both patterns oscillate at once, they slowly drift out of step and the motion moves across.

:::risba graf
opis: The displacements of pumps A (top) and B (bottom) in the 1.4 seconds after we displace only A. With a ratio of {p} between the constants of the pipe and the mount, the oscillation of pump A decreases almost to nothing, at which moment the oscillation of B is largest, and then it returns. In the app the ratio of the constants is changed with a slider.
x: 0 .. 1,4 | 0,2 | t [s]
y: -2,8 .. 2,8 | 1,4 | displacement
višina: 270
oznake: ne
oznakay: 1,4 | A
oznakay: -1,4 | B
oznakax: 0,0 | 0
oznakax: 0,2 | 0,2
oznakax: 0,4 | 0,4
oznakax: 0,6 | 0,6
oznakax: 0,8 | 0,8
oznakax: 1,0 | 1,0
oznakax: 1,2 | 1,2
oznakax: 1,4 | 1,4
drsnik: p | 0 .. 0,3 | 0,015 | 0,105 | ratio of the stiffnesses of the pipe and the mount
f: 1,4 + 0,6*(cos(50*x) + cos(50*sqrt(1 + 2*p)*x)) | modra
f: -1,4 + 0,6*(cos(50*x) - cos(50*sqrt(1 + 2*p)*x)) | oranžna
podnapis: Transfer of the oscillation, stiffness ratio {p}
:::

By the formula for a sum of cosines, $x_A = x_0\cos\frac{(\omega_2 - \omega_1)t}{2}\cos\frac{(\omega_1 + \omega_2)t}{2}$. The first, slow factor is zero for the first time at the time

$$t_p = \frac{\pi}{\omega_2 - \omega_1} = \frac{\pi}{5\,\mathrm{s^{-1}}} \approx 0.63\,\mathrm{s}.$$

The phenomenon is called **beating**. In the app, move the slider towards $0$: the weaker the coupling, the slower the transfer, but for identical pumps it is still complete. Only at $0$, without any coupling, does it disappear.

:::premisli
Two identical pumps on spring mounts are connected by a flexible pipe, and the oscillation transfers completely between them. We then place pump B on softer mounts. Will pump A still almost stop after a push?
---
No. A complete transfer requires that the pumps match in the natural frequency each would have if the other were held at rest. The motion of A is the sum of two oscillations with different frequencies. With softer mounts for B these oscillations are no longer equally strong, so they never cancel. An example: the mounts of A have a constant of $1.00\,\mathrm{MN/m}$, the pipe $0.105\,\mathrm{MN/m}$. If we reduce the constant of B's mounts from $1.00$ to $0.80\,\mathrm{MN/m}$, the amplitude of A falls only to approximately $69\,\%$ of its initial value.
:::

### From any system to a spring

What do a pump, a pendulum and a molecule have in common? For small displacements they all behave like a mass on a spring. Let us first take a single coordinate $q$ (a length or an angle).

**Definition.** A conservative system has an **equilibrium position** $q_0$ where $V'(q_0) = 0$. The position is **stable** if a small disturbance causes only small displacements; for this it is sufficient that the potential energy $V$ has a strict minimum there.

Let the displacement be $u = q - q_0$. We expand $V$ in a Taylor series. The constant does not affect the motion and the linear term is zero in equilibrium, so the first important term is, as a rule, quadratic:

$$V \approx V(q_0) + \tfrac{1}{2}V''(q_0)\,u^2.$$

The kinetic energy has the form $T = \frac{1}{2}m_e\dot u^2$, where the effective mass $m_e$ is taken at the equilibrium position. If $V''(q_0) > 0$, this is a harmonic oscillator with frequency

$$\omega = \sqrt{\frac{V''(q_0)}{m_e}}.$$

For a pendulum with mass $m$ and length $l$ we have $V = mgl(1 - \cos\theta)$, so $V''(0) = mgl$. Since $m_e = ml^2$, we get the familiar $\omega = \sqrt{g/l}$.

How small are “small” oscillations? The first neglected term lengthens the period of a pendulum by a fraction of approximately $\theta_0^2/16$. For an amplitude of $20^\circ = 0.349\,\mathrm{rad}$ this is less than $0.8\,\%$.

### Several coordinates: matrices instead of numbers

The position of a system with $n$ **degrees of freedom** is described by $n$ independent coordinates. We put the displacements from equilibrium into a column $\mathbf q$. For small displacements both energies are quadratic:

$$T = \tfrac{1}{2}\dot{\mathbf q}^{\mathsf T}\mathbf M\dot{\mathbf q}, \qquad V = \tfrac{1}{2}\mathbf q^{\mathsf T}\mathbf K\mathbf q.$$

The **mass matrix** $\mathbf M$ and the **stiffness matrix** $\mathbf K$ are symmetric. $\mathbf M$ is positive definite: $\mathbf a^{\mathsf T}\mathbf M\mathbf a > 0$ for every real $\mathbf a \neq \mathbf 0$, since every motion has positive kinetic energy. The equations of motion are

$$\mathbf M\ddot{\mathbf q} + \mathbf K\mathbf q = \mathbf 0.$$

For spring systems we obtain them directly from Newton's laws; the general derivation is in the section “More precisely”. For the pumps

$$\mathbf M = \begin{pmatrix} m & 0 \\ 0 & m \end{pmatrix}$$

$$\mathbf K = \begin{pmatrix} k + k_v & -k_v \\ -k_v & k + k_v \end{pmatrix}$$

We read a column of the matrix $\mathbf K$ like this: move the first coordinate by one unit, hold the others and write down the forces needed for this. If the masses move along the same line and the coordinates are their displacements, then on the diagonal we add up the stiffnesses of all the springs touching that mass, and off the diagonal there is the negative stiffness of the connecting spring.

### Normal modes

**Definition.** A **normal mode** (natural oscillation) is a motion $\mathbf q(t) = \mathbf a\cos(\omega t + \varphi)$ with $\mathbf a \neq \mathbf 0$: all the coordinates oscillate at the same **natural angular frequency** $\omega$ and in a constant ratio, determined by the **mode shape** $\mathbf a$.

We differentiate the trial solution twice, $\ddot{\mathbf q} = -\omega^2\mathbf q$, and substitute it into the equation of motion:

$$(\mathbf K - \omega^2\mathbf M)\,\mathbf a = \mathbf 0.$$

A non-zero solution exists exactly when the matrix in brackets is singular. This gives the **frequency equation**

$$\det(\mathbf K - \omega^2\mathbf M) = 0,$$

a polynomial of degree $n$ in $\lambda = \omega^2$. For each solution we determine the shape from the homogeneous system. It is determined only up to a factor; its size is chosen by the initial conditions.

**Theorem.** Let $\mathbf M$ be symmetric and positive definite and $\mathbf K$ symmetric, both real. Then:

1. all the eigenvalues $\lambda$ are real; if $\mathbf a^{\mathsf T}\mathbf K\mathbf a \ge 0$ for every real $\mathbf a$, they are also non-negative;
2. shapes with different eigenvalues are **orthogonal with respect to the mass**, $\mathbf a_r^{\mathsf T}\mathbf M\mathbf a_s = 0$;
3. there exist $n$ linearly independent shapes, which can be chosen to be pairwise orthogonal with respect to the mass.

**Proof.** (1) Let $\mathbf K\mathbf a = \lambda\mathbf M\mathbf a$, where $\lambda$ and $\mathbf a$ may be complex. We multiply from the left by $\mathbf a^*$ (conjugated and transposed) and get

$$\lambda = \frac{\mathbf a^*\mathbf K\mathbf a}{\mathbf a^*\mathbf M\mathbf a}.$$

For real symmetric matrices the numerator and the denominator are real, and the denominator is positive. Hence $\lambda$ is real and we may choose a real $\mathbf a$. If the numerator is never negative, then $\lambda \ge 0$.

(2) We multiply the equation $\mathbf K\mathbf a_r = \lambda_r\mathbf M\mathbf a_r$ by $\mathbf a_s^{\mathsf T}$, and the equation for $\mathbf a_s$ by $\mathbf a_r^{\mathsf T}$. Because of symmetry the left-hand sides are equal, and likewise $\mathbf a_s^{\mathsf T}\mathbf M\mathbf a_r = \mathbf a_r^{\mathsf T}\mathbf M\mathbf a_s$. We subtract and are left with $(\lambda_r - \lambda_s)\,\mathbf a_r^{\mathsf T}\mathbf M\mathbf a_s = 0$. Since $\lambda_r \neq \lambda_s$, the second factor is zero.

(3) We take the Cholesky factorisation of $\mathbf M$, $\mathbf M = \mathbf L\mathbf L^{\mathsf T}$. With the variable $\mathbf b = \mathbf L^{\mathsf T}\mathbf a$ we obtain the ordinary problem $\mathbf L^{-1}\mathbf K\mathbf L^{-\mathsf T}\mathbf b = \lambda\mathbf b$ with a symmetric matrix, which has an orthogonal basis of eigenvectors. ∎

Orthogonality allows us to decompose any motion. We write $\mathbf q(t) = \sum_r \eta_r(t)\,\mathbf a_r$ and multiply the equation of motion by $\mathbf a_s^{\mathsf T}$. Only the term $r = s$ survives:

$$\ddot\eta_s + \omega_s^2\eta_s = 0.$$

The **normal coordinates** $\eta_s$ therefore oscillate independently of one another and exchange no energy. We get the initial values by projection:

$$\eta_s(0) = \frac{\mathbf a_s^{\mathsf T}\mathbf M\,\mathbf q(0)}{\mathbf a_s^{\mathsf T}\mathbf M\,\mathbf a_s},$$

for $\dot\eta_s(0)$ we put $\dot{\mathbf q}(0)$ into the numerator. In the case of the pumps it is the *masses* that exchange energy, but never the *modes*. This is the answer to the puzzle from the introduction.

In the sketch the same motion is written twice: by pumps and by modes. First predict: you displace A by $10\,\mathrm{mm}$, and B in the same direction by $5\,\mathrm{mm}$. Will A again almost stop during the oscillation, and which mode will get more energy? Then drag the pumps into this position, release them and watch both energy bars. Finally change the stiffness of the pipe as well: what happens to the transfer time?

:::skica dve-crpalki/cev
opis: Interactive sketch. The student chooses the initial displacements of pumps A and B and the stiffness of the pipe; the same motion is shown by pumps and by modes, each time with an energy bar. Initially A is displaced by 10 mm and B is at rest: the first mode has 25.0 J all the time and the second 30.3 J, while the energy moves between the pumps and after 0.63 s A has almost none. For displacements of 10 and 5 mm the first mode gets 56.3 J and the second 7.6 J, and the amplitude of A falls only to 5 mm.
:::

If $\omega_s = 0$, the equation gives $\eta_s = \eta_s(0) + \dot\eta_s(0)\,t$: the motion takes place without a restoring force, because the springs are not deformed in it. An example is the free rotation of a whole shaft in its bearings.

:::premisli
Masses $m_A = 2\,\mathrm{kg}$ and $m_B = 1\,\mathrm{kg}$ are connected by springs. A measurement team reports their normal modes: at the lower natural frequency the displacements are in the ratio $1 : 1$, at the higher one in the ratio $1 : (-1)$. Why is something wrong with the report, if there is almost no damping?
---
Shapes with different frequencies must be orthogonal with respect to the mass. Here, however, $2 \cdot 1 \cdot 1 + 1 \cdot 1 \cdot (-1) = 1$, which is not zero. If the first shape is $1 : 1$, the second must be $1 : (-2)$: the lighter mass oscillates with twice the amplitude. In practice such a check is a common test of a measurement.
:::

### Procedure

(1) Choose coordinates measured from the equilibrium position. (2) Write down $\mathbf M$ and $\mathbf K$; check the symmetry. (3) Solve $\det(\mathbf K - \omega^2\mathbf M) = 0$. (4) Find the shape for each $\omega_r^2$. (5) Check orthogonality with respect to the mass. (6) Determine the normal coordinates from the initial conditions.

## Rešeni primeri

### Example 1 (easier): coupled pendulums

Two identical pendulums hang in a lecture theatre: light rods of length $l = 0.80\,\mathrm{m}$ with small balls of mass $m = 0.50\,\mathrm{kg}$. At a distance $h = 0.40\,\mathrm{m}$ below the pivots they are connected by a light horizontal spring with $k = 2.0\,\mathrm{N/m}$, which is unstretched in equilibrium. Find the natural angular frequencies and the time in which the oscillation first transfers from one pendulum to the other. Take $g = 9.81\,\mathrm{m/s^2}$.

**Podatki:** $l = 0.80\,\mathrm{m}$, $m = 0.50\,\mathrm{kg}$, $h = 0.40\,\mathrm{m}$, $k = 2.0\,\mathrm{N/m}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** $\omega_1$, $\omega_2$, transfer time $t_p$

:::formula
$ml^2\ddot\theta_1 = -mgl\,\theta_1 - kh^2(\theta_1 - \theta_2)$ and symmetrically for $\theta_2$; $\quad t_p = \dfrac{\pi}{\omega_2 - \omega_1}$
:::

**Rešitev:**

1. For small angles the spring stretches by $h(\theta_1 - \theta_2)$, and its force has a lever arm of $h$. Hence the factor $h^2$ in the torque equation.
2. The pendulums are identical, so the shapes are $(1, 1)$ and $(1, -1)$, as for the pumps.
3. Oscillating in step does not stretch the spring: $\omega_1^2 = g/l = 9.81/0.80 = 12.2625$, so $\omega_1 \approx 3.502\,\mathrm{s^{-1}}$.
4. In the opposite oscillation $\theta_2 = -\theta_1$ and the spring stretches by twice $h\theta_1$, so $\omega_2^2 = \dfrac{g}{l} + \dfrac{2kh^2}{ml^2}$. The addition is $\dfrac{2 \cdot 2.0 \cdot 0.16}{0.50 \cdot 0.64} = 2.0$, so $\omega_2 = \sqrt{14.2625} \approx 3.777\,\mathrm{s^{-1}}$.
5. The difference is $0.2748\,\mathrm{s^{-1}}$ and $t_p = \pi/0.2748 \approx 11.4\,\mathrm{s}$.
6. Answer: the natural angular frequencies are $3.50\,\mathrm{s^{-1}}$ and $3.78\,\mathrm{s^{-1}}$. The oscillation transfers in approximately $11.4\,\mathrm{s}$, that is, in approximately six and a half oscillations.

### Example 2: a vibration absorber on a fan

An extractor fan in a paint shop has, together with its housing, a mass of $m_1 = 240\,\mathrm{kg}$ and stands on springs with $k_1 = 2.40\,\mathrm{MN/m}$. It rotates with angular frequency $\Omega = 100\,\mathrm{s^{-1}}$ ($955$ revolutions per minute) and shakes strongly, because it runs exactly at resonance. An additional mass $m_2 = 20\,\mathrm{kg}$ is attached to it on a spring with $k_2 = 0.20\,\mathrm{MN/m}$. (a) Find the natural frequencies and mode shapes of the new system. (b) The unbalanced rotor acts on the fan with a force $F_0\cos\Omega t$, $F_0 = 500\,\mathrm{N}$. With what amplitudes do the masses oscillate in the steady state? We consider only vertical motion and neglect damping.

**Podatki:** $m_1 = 240\,\mathrm{kg}$, $m_2 = 20\,\mathrm{kg}$, $k_1 = 2.40\,\mathrm{MN/m}$, $k_2 = 0.20\,\mathrm{MN/m}$, $\Omega = 100\,\mathrm{s^{-1}}$, $F_0 = 500\,\mathrm{N}$
**Iščemo:** $\omega_1$, $\omega_2$, the shapes, the amplitudes $a_1$ and $a_2$

:::formula
$\det(\mathbf K - \omega^2\mathbf M) = 0$; for forced oscillation $(\mathbf K - \Omega^2\mathbf M)\,\mathbf a = \mathbf F$
:::

**Rešitev:**

1. Both springs touch the fan, only one touches the additional mass. Therefore $K_{11} = k_1 + k_2 = 2.60\,\mathrm{MN/m}$, $K_{12} = -0.20\,\mathrm{MN/m}$ and $K_{22} = 0.20\,\mathrm{MN/m}$.
2. For nicer numbers we introduce $z = \omega^2/\Omega^2$. In units of $\mathrm{MN/m}$ we have $m_1\Omega^2 = 2.40$ and $m_2\Omega^2 = 0.20$.
3. (a) The frequency equation: $(2.6 - 2.4z)(0.2 - 0.2z) - 0.2^2 = 0$. We rearrange it into $z^2 - \frac{25}{12}z + 1 = 0$ with the solutions $z_1 = \frac{3}{4}$ and $z_2 = \frac{4}{3}$.
4. Natural angular frequencies: $\omega_1 = 100\sqrt{0.75} \approx 86.6\,\mathrm{s^{-1}}$ and $\omega_2 = 100\sqrt{4/3} \approx 115.5\,\mathrm{s^{-1}}$.
5. The shapes from the second row, $(0.2 - 0.2z)a_2 = 0.2a_1$: for $z_1$ we have $a_2 = 4a_1$, for $z_2$ we have $a_2 = -3a_1$. Check: $240 \cdot 1 \cdot 1 + 20 \cdot 4 \cdot (-3) = 0$.
6. (b) The steady-state oscillation has the frequency of the force, so we substitute $\mathbf q = \mathbf a\cos\Omega t$ and get $(\mathbf K - \Omega^2\mathbf M)\,\mathbf a = \mathbf F$. At $z = 1$ the second row is $-0.2a_1 + 0 \cdot a_2 = 0$, so $a_1 = 0$. The first row gives $-k_2a_2 = F_0$, so $a_2 = -500/200\,000 = -0.0025$ (in metres).
7. Answer: in this model the fan stands still, while the additional mass oscillates with an amplitude of $2.5\,\mathrm{mm}$ and through its spring balances the force of the rotor all the time. The price is two new resonances, at approximately $827$ and $1103$ revolutions per minute. The solution is therefore good at a constant rotational speed.

### Example 3 (exam level): a compressor on two springs

We treat a reciprocating compressor of mass $m = 1000\,\mathrm{kg}$ as a rigid body. Its moment of inertia about the horizontal axis through the centre of mass, perpendicular to the picture, is $J = 640\,\mathrm{kg\,m^2}$. It stands on vertical springs, $1.00\,\mathrm{m}$ to the left and $1.00\,\mathrm{m}$ to the right of the centre of mass, with $k_L = 224\,\mathrm{kN/m}$ and $k_D = 416\,\mathrm{kN/m}$. (a) Write down $\mathbf M$ and $\mathbf K$ for the vertical displacement of the centre of mass $y$ and a small rotation $\varphi$. (b) Find the natural frequencies and the point that is at rest in each mode. (c) The compressor is supposed to run at $320$ revolutions per minute. Assess this.

**Podatki:** $m = 1000\,\mathrm{kg}$, $J = 640\,\mathrm{kg\,m^2}$, springs at $x = -1.00\,\mathrm{m}$ and $x = 1.00\,\mathrm{m}$, $k_L = 224\,\mathrm{kN/m}$, $k_D = 416\,\mathrm{kN/m}$, $n = 320\,\mathrm{min^{-1}}$
**Iščemo:** $\mathbf M$, $\mathbf K$, $\omega_1$, $\omega_2$, the nodes (points at rest) $x_1$ and $x_2$

:::formula
displacement of the point at $x$: $y + x\varphi$; $\quad V = \frac{1}{2}k_L(y - \varphi)^2 + \frac{1}{2}k_D(y + \varphi)^2$ ($x$ in metres)
:::

**Rešitev:**

1. (a) The kinetic energy is $\frac{1}{2}m\dot y^2 + \frac{1}{2}J\dot\varphi^2$, so $\mathbf M$ is diagonal with the entries $m$ and $J$.
2. We expand the squares in $V$ and read off, in units of $\mathrm{kN}$ and $\mathrm{m}$: $K_{11} = 224 + 416 = 640$, $K_{12} = 416 - 224 = 192$, $K_{22} = 224 + 416 = 640$. The vertical motion and the rocking are coupled, because the springs are not equally stiff.
3. (b) With the mass in tonnes and $\lambda = \omega^2$ the frequency equation is $(640 - \lambda)(640 - 0.64\lambda) - 192^2 = 0$. We rearrange and divide by $0.64$: $\lambda^2 - 1640\lambda + 582\,400 = 0$.
4. The discriminant is $1640^2 - 4 \cdot 582\,400 = 360\,000$, so $\lambda = (1640 \pm 600)/2$, that is, $520$ and $1120$ (in $\mathrm{s^{-2}}$).
5. The angular frequencies: $\omega_1 = \sqrt{520} \approx 22.8\,\mathrm{s^{-1}}$ and $\omega_2 = \sqrt{1120} \approx 33.5\,\mathrm{s^{-1}}$.
6. The shapes from the first row, $(640 - \lambda)y + 192\varphi = 0$: for $\lambda_1$ we have $y = -1.6\varphi$, for $\lambda_2$ we have $y = 0.4\varphi$ ($y$ in metres).
7. The point with $y + x\varphi = 0$ is at rest. The nodes are $x_1 = 1.6\,\mathrm{m}$ (to the right of the right-hand spring) and $x_2 = -0.4\,\mathrm{m}$. Check of orthogonality: $1000 \cdot (-1.6) \cdot 0.4 + 640 = 0$.
8. (c) The second natural frequency corresponds to $\dfrac{60 \cdot 33.466}{2\pi} \approx 319.6$ revolutions per minute, which is almost exactly the operating speed.
9. Answer: the natural angular frequencies are $22.8\,\mathrm{s^{-1}}$ and $33.5\,\mathrm{s^{-1}}$. At $320\,\mathrm{min^{-1}}$ the machine would excite the second mode at resonance, so the rotational speed or the springs must be changed. A connection that is disturbed mainly by vertical motion is best placed, for this mode, at the node, $0.4\,\mathrm{m}$ to the left of the centre of mass.

:::risba skica
opis: The shapes of the two normal modes of the compressor. The horizontal dashed line is the equilibrium position from the left-hand spring at −1 m to the right-hand one at 1 m. The first mode, labelled 1, is a gently sloping line with a node at 1.6 m, to the right of the right-hand spring. The second mode, labelled 2, is a steep line with a node at −0.4 m.
območje: -1,8; -1,3 .. 2,4; 1,5
enota: 72
črta: -1,6; 0 -> 2,1; 0 | siva črtkano
črta: -1; 0,975 -> 1; 0,225 | modra debelo
črta: 1; 0,225 -> 1,6; 0 | modra črtkano
črta: -1; -0,36 -> 1; 0,84 | oranžna debelo
točka: 1,6; 0 | 1,6 m | pod
točka: -0,4; 0 | −0,4 m | nad levo
točka: 0; 0 | T | pod
napis: -1; 1,16 | mode 1 | sredina
napis: 1,1; 1 | mode 2 | sredina
napis: -1; -0,95 | left spring | sredina
napis: 1; -0,95 | right spring | sredina
črta: -1; -0,75 -> -1; -0,42 | siva
črta: 1; -0,75 -> 1; -0,08 | siva
podnapis: A node is a point that is at rest in a mode
:::

### Example 4: your turn – a turbine and a generator on a common shaft

The rotors of a turbine and a generator are on a long shaft that rotates freely in its bearings. The moments of inertia are $J_1 = 600\,\mathrm{kg\,m^2}$ and $J_2 = 300\,\mathrm{kg\,m^2}$, and the torsional stiffness of the shaft between them is $k_t = 2.0\,\mathrm{MN\,m/rad}$. Find both natural frequencies and the shape of the torsional oscillation.

**Podatki:** $J_1 = 600\,\mathrm{kg\,m^2}$, $J_2 = 300\,\mathrm{kg\,m^2}$, $k_t = 2.0 \cdot 10^6\,\mathrm{N\,m/rad}$
**Iščemo:** $\omega_1$, $\omega_2$, ratio of the angles $\theta_1 : \theta_2$, position of the node

:::formula
$J_1\ddot\theta_1 = -k_t(\theta_1 - \theta_2)$, $\quad J_2\ddot\theta_2 = -k_t(\theta_2 - \theta_1)$
:::

**Rešitev:**

1. All the entries of the matrix $\mathbf K$ have magnitude $k_t$; off the diagonal they are negative. The determinant of $\mathbf K$ is zero, so we expect $\omega_1 = 0$: the shaft rotates as a whole, $(1, 1)$.
2. The frequency equation $(k_t - J_1\lambda)(k_t - J_2\lambda) - k_t^2 = 0$ simplifies to $\lambda\left[J_1J_2\lambda - k_t(J_1 + J_2)\right] = 0$.
3. Now continue on your own: calculate the non-zero frequency, determine the shape from orthogonality and say where on the shaft is the point that, in the torsional oscillation, is at rest relative to the uniform rotation.

:::premisli
Rotors with moments of inertia $J_1 = 600\,\mathrm{kg\,m^2}$ and $J_2 = 300\,\mathrm{kg\,m^2}$ are connected by a uniform shaft of torsional stiffness $k_t = 2.0\,\mathrm{MN\,m/rad}$ that rotates freely in its bearings. What is the frequency of the torsional oscillation, and where on the shaft is the node, the point that is at rest in this oscillation?
---
$\omega_2^2 = k_t\left(\frac{1}{J_1} + \frac{1}{J_2}\right) = \frac{2.0 \cdot 10^6}{200} = 10^4\,\mathrm{s^{-2}}$, so $\omega_2 = 100\,\mathrm{s^{-1}}$ or $15.9\,\mathrm{Hz}$. Orthogonality to the shape $(1, 1)$ requires $600\theta_1 + 300\theta_2 = 0$, so $\theta_1 : \theta_2 = 1 : (-2)$. The rotation varies linearly along a uniform shaft, so the node is a third of the way along the shaft from the turbine: closer to the rotor with the larger moment of inertia.
:::

## Pogoste napake

- **“Each mass has its own natural frequency.”** With two identical pumps it seems that the frequency belongs to a pump. A natural frequency belongs to a *mode*, that is, to the whole system. As a rule, all the frequencies appear in the motion of a single mass.
- **Orthogonality without the mass.** Anyone who checks $\mathbf a_1^{\mathsf T}\mathbf a_2 = 0$ will reject a correct solution: in Example 2 $1 \cdot 1 + 4 \cdot (-3) = -11$. $\mathbf M$ belongs between the shapes. Without it the condition holds in general only if $\mathbf M$ is a multiple of the identity matrix.
- **Wrong sign of the coupling.** Some write the force $-k_v(x_A - x_B)$ for both masses. Then the matrix $\mathbf K$ is not symmetric and Newton's third law does not hold. The force on B is determined by the difference $x_B - x_A$.
- **“An initial displacement of one mass is a normal mode.”** With a diagonal matrix $\mathbf M$, the shape $(1, 0)$ satisfies the equation $(\mathbf K - \omega^2\mathbf M)\mathbf a = \mathbf 0$ only if $K_{21} = 0$, that is, if the masses are not coupled.
- **Linearising away from equilibrium.** If you measure the coordinates from the unstretched spring instead of from the equilibrium position, constant terms (the weight) remain in the equations and the trial solution with a cosine does not satisfy them.

## Povzetek

- **Small oscillations** are described by displacements from a stable equilibrium position; the energies are then quadratic:

$$\mathbf M\ddot{\mathbf q} + \mathbf K\mathbf q = \mathbf 0$$

- **A normal mode** is an oscillation of all the coordinates at the same frequency and in a constant ratio.
- **The natural frequencies** are the solutions of the frequency equation:

$$\det(\mathbf K - \omega^2\mathbf M) = 0$$

- **Orthogonality:** shapes with different frequencies satisfy $\mathbf a_r^{\mathsf T}\mathbf M\mathbf a_s = 0$.
- **Superposition:** the general motion is a sum of normal modes; the normal coordinates oscillate independently.
- **Beating** of identical coupled pendulums: the energy first transfers after a time

$$t_p = \frac{\pi}{\omega_2 - \omega_1}$$

- **Zero frequency** means motion without a restoring force, for example the free rotation of a whole shaft.

## Za izpit

You must be able to state:

- when an equilibrium position is stable and how to get the frequency of small oscillations from $V''$;
- the definition of a normal mode and the derivation of the frequency equation;
- the theorem on eigenvalues and orthogonality with the conditions on $\mathbf M$ and $\mathbf K$, and the proof of the first two points;
- how to determine the normal coordinates from the initial conditions;
- the derivation of the modes and the transfer time for identical coupled pendulums;
- the meaning of a mode with zero frequency.

### Task 1

A crane is at rest. On a rope of length $l_1 = 5.0\,\mathrm{m}$ hangs a hook with a pulley, $m_1 = 200\,\mathrm{kg}$, and below it, on a steel cable of length $l_2 = 3.0\,\mathrm{m}$, a load, $m_2 = 600\,\mathrm{kg}$. The hook and the load are point masses, the ropes are light, $g = 9.81\,\mathrm{m/s^2}$. (a) For small horizontal displacements $x_1$ (hook) and $x_2$ (load) derive the equations of motion. (b) Find the natural periods and mode shapes. (c) The crane operator estimates the swinging of the load with a single pendulum of length $8.0\,\mathrm{m}$. How large is the error, and what does the operator overlook?

**Rešitev:**

1. (a) For small angles the forces in the ropes are, to first order, equal to the static ones: the upper one carries $S_1 = (m_1 + m_2)g$, the lower one $S_2 = m_2g$. The gradients are $x_1/l_1$ and $(x_2 - x_1)/l_2$.
2. The horizontal forces give $m_1\ddot x_1 = -(m_1 + m_2)g\dfrac{x_1}{l_1} + m_2g\dfrac{x_2 - x_1}{l_2}$ and $m_2\ddot x_2 = -m_2g\dfrac{x_2 - x_1}{l_2}$.
3. (b) We substitute the trial solution and denote $u = \omega^2l_2/g$. Since $(m_1 + m_2)/m_1 = 4$, $m_2/m_1 = 3$ and $l_2/l_1 = 0.6$, we get the system $(4 \cdot 0.6 + 3 - u)x_1 - 3x_2 = 0$ and $-x_1 + (1 - u)x_2 = 0$.
4. The frequency equation is $(5.4 - u)(1 - u) - 3 = 0$, so $u^2 - 6.4u + 2.4 = 0$ with the solutions $u_1 = 0.4$ and $u_2 = 6$.
5. From $\omega^2 = ug/l_2$: $\omega_1^2 = 0.4 \cdot 9.81/3.0 = 1.308$ and $\omega_2^2 = 6 \cdot 9.81/3.0 = 19.62$ (in $\mathrm{s^{-2}}$).
6. The periods: $t_1 = 2\pi/\sqrt{1.308} \approx 5.49\,\mathrm{s}$ and $t_2 = 2\pi/\sqrt{19.62} \approx 1.42\,\mathrm{s}$.
7. The shapes from $x_1 = (1 - u)x_2$: $(0.6, 1)$ and $(-5, 1)$. Check: $200 \cdot 0.6 \cdot (-5) + 600 \cdot 1 \cdot 1 = 0$.
8. (c) A single pendulum gives $2\pi\sqrt{8.0/9.81} \approx 5.67\,\mathrm{s}$, approximately $3\,\%$ too much.
9. Answer: the periods are $5.49\,\mathrm{s}$ and $1.42\,\mathrm{s}$. The estimate with a single pendulum is good for the slow oscillation, but it overlooks the fast mode, in which the hook oscillates with five times the amplitude of the load and in the opposite direction.

### Task 2

Three identical troughs of a vibrating conveyor, each of mass $m = 50\,\mathrm{kg}$, are connected in a row by four identical springs with $k = 20\,\mathrm{kN/m}$: wall, trough 1, trough 2, trough 3, wall. The system, at rest, receives an impact after which trough 1 has velocity $v_0 = 0.40\,\mathrm{m/s}$ and the other two are at rest. (a) Find the natural frequencies and mode shapes. (b) Write down $x_2(t)$ with numerical amplitudes. (c) How is the energy of the impact distributed among the modes? (d) Why does a damper connected between a wall and trough 2 not damp the second mode?

**Rešitev:**

1. (a) The matrix $\mathbf K$ has $2k$ on the diagonal, $-k$ next to it and $0$ in the corners. With $\mu = m\omega^2/k$ the frequency equation is $(2 - \mu)\left[(2 - \mu)^2 - 2\right] = 0$.
2. The solutions are $\mu = 2 - \sqrt{2}$, $\mu = 2$ and $\mu = 2 + \sqrt{2}$. Since $k/m = 400\,\mathrm{s^{-2}}$, the angular frequencies are $\omega_1 \approx 15.3\,\mathrm{s^{-1}}$, $\omega_2 \approx 28.3\,\mathrm{s^{-1}}$ and $\omega_3 \approx 37.0\,\mathrm{s^{-1}}$.
3. The first row, $(2 - \mu)a_1 = a_2$, and the third, $(2 - \mu)a_3 = a_2$, give the shapes $(1, \sqrt{2}, 1)$, $(1, 0, -1)$ and $(1, -\sqrt{2}, 1)$.
4. (b) The initial displacements are zero, the velocities $(v_0, 0, 0)$. In the projection the denominators $\mathbf a_r^{\mathsf T}\mathbf M\mathbf a_r$ are, in order, $4m$, $2m$, $4m$, and the numerator is $mv_0$ each time. It follows that $\dot\eta_1(0) = v_0/4$, $\dot\eta_2(0) = v_0/2$, $\dot\eta_3(0) = v_0/4$.
5. Each normal coordinate is $\eta_r = \dfrac{\dot\eta_r(0)}{\omega_r}\sin\omega_rt$. For the middle trough
   $$x_2 = \frac{\sqrt{2}\,v_0}{4}\left(\frac{\sin\omega_1t}{\omega_1} - \frac{\sin\omega_3t}{\omega_3}\right).$$
6. The factor in front of the brackets is $0.1414\,\mathrm{m/s}$, so the amplitudes are $0.1414/15.31 \approx 0.00924$ and $0.1414/36.96 \approx 0.00383$ (in metres). So $x_2 \approx 9.24\,\mathrm{mm}\,\sin\omega_1t$ $-\ 3.83\,\mathrm{mm}\,\sin\omega_3t$.
7. (c) The total energy is $\frac{1}{2} \cdot 50 \cdot 0.40^2 = 4.0\,\mathrm{J}$. The share of a mode is $\frac{1}{2}\left(\mathbf a_r^{\mathsf T}\mathbf M\mathbf a_r\right)\dot\eta_r(0)^2$, which gives $1.0$, $2.0$ and $1.0\,\mathrm{J}$. The sum agrees.
8. (d) In the second mode trough 2 is at rest. The damper acts with a force proportional to the velocity, and there this is zero all the time.
9. Answer: the angular frequencies are $15.3$, $28.3$ and $37.0\,\mathrm{s^{-1}}$; the middle trough oscillates only at the first and the third. Half of the energy is taken up by the second mode, which has to be damped at trough 1 or 3.

### Task 3

a) State precisely the theorem on the eigenvalues and shapes of the problem $\mathbf K\mathbf a = \lambda\mathbf M\mathbf a$ and prove orthogonality. b) For two masses, $m_1 = 2\,\mathrm{kg}$ and $m_2 = 1\,\mathrm{kg}$, the measured shapes were $(1, 1)$ at $\omega_1^2 = 100\,\mathrm{s^{-2}}$ and $(1, -2)$ at $\omega_2^2 = 400\,\mathrm{s^{-2}}$. Check whether they are compatible and calculate $\mathbf K$. c) Justify whether this is true: “If $V''(q_0) = 0$ in equilibrium, the equilibrium is not stable.”

**Rešitev:**

1. a) Theorem: if $\mathbf M$ and $\mathbf K$ are real and symmetric and $\mathbf M$ is positive definite, then the eigenvalues are real, shapes with different eigenvalues are orthogonal with respect to $\mathbf M$, and there exist $n$ linearly independent shapes.
2. Proof: from $\mathbf K\mathbf a_r = \lambda_r\mathbf M\mathbf a_r$ and $\mathbf K\mathbf a_s = \lambda_s\mathbf M\mathbf a_s$ it follows by symmetry that $\lambda_r\mathbf a_s^{\mathsf T}\mathbf M\mathbf a_r = \mathbf a_s^{\mathsf T}\mathbf K\mathbf a_r = \lambda_s\mathbf a_s^{\mathsf T}\mathbf M\mathbf a_r$. For $\lambda_r \neq \lambda_s$ we therefore have $\mathbf a_s^{\mathsf T}\mathbf M\mathbf a_r = 0$.
3. b) Compatibility: $2 \cdot 1 \cdot 1 + 1 \cdot 1 \cdot (-2) = 0$. The shapes are orthogonal with respect to the mass.
4. The first shape requires $\mathbf K(1, 1)^{\mathsf T} = 100\,(2, 1)^{\mathsf T} = (200, 100)^{\mathsf T}$, the second $\mathbf K(1, -2)^{\mathsf T} = 400\,(2, -2)^{\mathsf T} = (800, -800)^{\mathsf T}$.
5. The first row: $K_{11} + K_{12} = 200$ and $K_{11} - 2K_{12} = 800$, so $K_{12} = -200$ and $K_{11} = 400$. The second row: $K_{21} + K_{22} = 100$ and $K_{21} - 2K_{22} = -800$, so $K_{22} = 300$ and $K_{21} = -200$ (all in $\mathrm{N/m}$).
6. The matrix is symmetric, as it must be: the coupling spring has $200\,\mathrm{N/m}$, and the springs leading to the walls have $200$ and $100\,\mathrm{N/m}$.
7. c) The statement is not true. For $V = cq^4$ with $c > 0$ the second derivative at $q_0 = 0$ is zero, but $V$ has a strict minimum there, so the position is stable. Only the formula for $\omega$ fails: the oscillation is not harmonic and the period depends on the amplitude. For $V = -cq^4$ the second derivative is also zero, but the position is unstable. Here the higher-order terms decide the stability.

## Drugače: Korak za korakom s številkami

We can find the lowest frequency without a determinant, by guessing in a way that corrects itself. Take the crane from Task 1: a hook of $200\,\mathrm{kg}$ on $5\,\mathrm{m}$, and a load of $600\,\mathrm{kg}$ another $3\,\mathrm{m}$ lower.

In an oscillation with shape $(x_1, x_2)$ the masses are acted on by inertial forces proportional to $m_1x_1$ and $m_2x_2$. We calculate how the ropes would be deflected if these forces acted statically, and obtain a better shape. The deflection of the hook is proportional to $5(200x_1 + 600x_2)/800$, and the load moves a further $3x_2$.

1. We guess $(1, 1)$. The deflections are $5 \cdot 800/800 = 5$ and $5 + 3 = 8$. The new shape is $(0.625, 1)$.
2. From it: $5 \cdot 725/800 \approx 4.531$ and $7.531$. The shape is $(0.6017, 1)$.
3. Once more: $4.502$ and $7.502$. The shape is $(0.6001, 1)$.

The shape settles at $(0.6, 1)$. A normal mode is therefore a shape that its own inertial forces reproduce exactly. The last number also gives the frequency. The true deflection of the load is $7.502\,\omega_1^2/g$ and must equal the initial $1$, so $\omega_1^2 \approx g/7.502 \approx 1.308\,\mathrm{s^{-2}}$. In general the procedure settles at the lowest mode, if the initial shape contains at least a little of it. Here it is fast, because $\omega_1^2$ and $\omega_2^2$ are in the ratio $1 : 15$.

## Drugače: Uporaba v stroki

**Mechanical engineering.** When a machine is developed, modal analysis is often carried out: the structure is fitted with accelerometers in several places, struck with an instrumented hammer, and the frequencies and shapes are determined from the responses. The operating speeds are then, if possible, chosen far enough from the natural frequencies. A sensor or a damper at a node of a mode does not detect or does not damp that mode.

**Power engineering.** A shaft with turbine stages and a generator has several torsional modes. In a short circuit close to the generator the torque on the rotor oscillates at the mains frequency, and in an asymmetrical fault also at twice that frequency. In a $50\,\mathrm{Hz}$ network the designer therefore checks that the torsional frequencies are not close to $50\,\mathrm{Hz}$ and $100\,\mathrm{Hz}$.

**Mechatronics.** A flexible link between a motor and a robot arm is the system from Example 4: two moments of inertia and a spring. A controller that is too fast compared with the frequency of such a mode can excite it.

**Molecular physics.** The atoms in a molecule oscillate about a minimum of the potential energy. A molecule has modes with zero frequency (translation and rotation of the whole), while the remaining modes are vibrations. Many of them are detected by infrared and Raman spectroscopy; some are detected by neither because of the symmetry of the molecule.

## Drugače: Bolj natančno

**Where the general form of the equations of motion comes from.** Let the system be conservative, and let the constraints restrict only the position (holonomic constraints) and be independent of time. The kinetic energy is $T = \frac{1}{2}\sum_{i,j}m_{ij}(\mathbf q)\dot q_i\dot q_j$. We expand Lagrange's equations

$$\frac{\mathrm d}{\mathrm dt}\frac{\partial T}{\partial\dot q_i} - \frac{\partial T}{\partial q_i} + \frac{\partial V}{\partial q_i} = 0$$

to first order in the displacements and velocities. We may replace the coefficients $m_{ij}(\mathbf q)$ by their values in equilibrium, $M_{ij} = m_{ij}(\mathbf 0)$, because the corrections would give products of small quantities. For the same reason $\partial T/\partial q_i$ drops out. From the expansion of $V$, what remains is $K_{ij} = \partial^2V/\partial q_i\partial q_j$ in equilibrium. We get $\mathbf M\ddot{\mathbf q} + \mathbf K\mathbf q = \mathbf 0$; the symmetry of $\mathbf K$ is a consequence of the equality of mixed derivatives.

**Rayleigh quotient.** For any real $\mathbf a \neq \mathbf 0$ we define

$$R(\mathbf a) = \frac{\mathbf a^{\mathsf T}\mathbf K\mathbf a}{\mathbf a^{\mathsf T}\mathbf M\mathbf a}.$$

Let us write $\mathbf a = \sum_r c_r\mathbf a_r$ with shapes for which $\mathbf a_r^{\mathsf T}\mathbf M\mathbf a_r = 1$. Because of orthogonality $R = \sum_r c_r^2\omega_r^2/\sum_r c_r^2$, so it is a weighted average of the squares of the natural frequencies. Every guessed shape therefore gives an upper bound for $\omega_1^2$, with equality for the true shape.

For the fan from Example 2 the true shape of the first mode is $(1, 4)$. If we guess $(1, 3)$, then $R = 3.2 \cdot 10^6/420 \approx 7619\,\mathrm{s^{-2}}$ and $\omega \approx 87.3\,\mathrm{s^{-1}}$ instead of $86.6\,\mathrm{s^{-1}}$. The ratio of the displacements is wrong by a quarter, the frequency by less than one per cent, because the error of $R$ is of second order in the error of the shape.

## Preveri se

? Two identical coupled pendulums are initially at rest; we displace the first one and release it. The graph shows the displacement of the first pendulum. The lower natural angular frequency is $3.00\,\mathrm{s^{-1}}$. What is the higher one, in $\mathrm{s^{-1}}$?
:::risba graf
opis: The oscillation of the first pendulum over 9 seconds. The amplitude decreases from its initial value of 1 to zero at 4 seconds and rises again to 1 at 8 seconds.
x: 0 .. 9 | 1 | t [s]
y: -1,2 .. 1,2 | 0,5 | x/x₀
f: cos(0,3927*x)*cos(3,3927*x) | modra debelo
f: abs(cos(0,3927*x)) | siva črtkano
f: -abs(cos(0,3927*x)) | siva črtkano
:::
= 3.79 | 0.03
~ 4.57 | From 4 seconds you calculated 2π/4; by the first standstill the phases have drifted apart by π, not by 2π.
~ 3.39 | This is the average of the two frequencies, at which the oscillation takes place under the envelope.
~ 2.21 | You subtracted the difference; the lower frequency is given.
> At the first standstill $(\omega_2 - \omega_1)t = \pi$. Therefore $\omega_2 = 3.00 + \pi/4 \approx 3.79\,\mathrm{s^{-1}}$.

? Which statement is true for any undamped system with a symmetric matrix $\mathbf K$ and a symmetric, positive definite matrix $\mathbf M$?
- Each mass oscillates at its own natural frequency.
~ A frequency belongs to a mode, in which as a rule several masses move at once.
+ Shapes $\mathbf a_1$ and $\mathbf a_2$ with different eigenvalues satisfy $\mathbf a_1^{\mathsf T}\mathbf M\mathbf a_2 = 0$.
- Shapes with different eigenvalues satisfy $\mathbf a_1^{\mathsf T}\mathbf a_2 = 0$.
~ For unequal masses this does not hold in general; the mass matrix belongs in the product.
- All the natural frequencies are different from zero.
~ A free shaft with two rotors also has a mode with zero frequency.
> Orthogonality with respect to the mass follows from the symmetry of both matrices and the different eigenvalues.

? For pumps with masses $m$, mounts $k$ and coupling $k_v$ a student writes: (1) $m\ddot x_A = -kx_A - k_v(x_A - x_B)$, (2) $m\ddot x_B = -kx_B - k_v(x_A - x_B)$, (3) the trial solution $\mathbf a\cos\omega t$, (4) sets the determinant equal to zero. In which step is the first mistake?
- In step (1), because the force of the pipe should be positive.
~ If $x_A > x_B$, the pipe pulls A back, in the negative direction; the sign is correct.
+ In step (2), because the force of the pipe on B must be opposite to the force on A.
- In step (3), because the masses have different frequencies.
~ In a normal mode both masses oscillate at the same frequency, so the trial solution is correct.
- In step (4), because it is the matrix that is set equal to zero, not the determinant.
~ A non-zero shape exists exactly when the determinant equals zero.
> The correct equation is $m\ddot x_B = -kx_B - k_v(x_B - x_A)$. Another sign of the mistake is the non-symmetric matrix $\mathbf K$.

? We assemble two equal masses $m$ and equal springs $k$ in different ways. Order the motions from the lowest to the highest natural frequency.
1. masses with a spring between them, without walls; they move together in the same direction
2. wall – mass – mass – wall, three springs; the masses oscillate in the same direction
3. masses with a spring between them, without walls; they oscillate in opposite directions
4. wall – mass – mass – wall, three springs; the masses oscillate in opposite directions
> The squares of the frequencies are $0$, $k/m$, $2k/m$ and $3k/m$. In the opposite oscillation the middle spring is deformed by twice the displacement.

? A fan with an additional mass on a spring (as in Example 2) has run smoothly for years at $955$ revolutions per minute. After a frequency converter is installed, it is run at $1100$ revolutions and vibrates strongly. What is the most likely cause?
- The additional mass is now too light, so it no longer affects the oscillation.
~ On the contrary, it has a strong effect: it is precisely because of it that the system has two resonances instead of one.
+ The rotational speed has come close to the higher natural frequency of the system of the fan and the additional mass.
- At higher rotational speeds there is always more vibration; resonance is not important here.
~ The unbalance force does grow with speed, but from $955$ to $1100$ only by a third; that does not explain such a large change.
- The natural frequency of the fan has halved because of the faster rotation.
~ In this model the natural frequencies are determined by the masses and springs; the rotational speed does not change them.
> The system with the additional mass has resonances at approximately $827$ and $1103$ revolutions per minute. The absorber is tuned to a single operating speed.

:::simboli
m | mass | | kg
k | spring constant | | N/m
k_v | constant of the connecting spring (the pipe) | | N/m
x_A, x_B | displacements of pumps A and B | | m | from the equilibrium position
\ddot x_A, \ddot x_B | accelerations of pumps A and B | | m/s^2
x_0 | initial displacement | | m
\omega | natural angular frequency | | s^{-1}
\omega_1, \omega_2, \omega_3 | natural angular frequencies of the modes | | s^{-1} | $\omega_1$ is the lowest
\omega_s, \omega_r | natural angular frequency of the chosen mode | | s^{-1}
t | time | | s
t_p | time of the first transfer of the oscillation | t_p = \frac{\pi}{\omega_2 - \omega_1} | s
q, q_0 | coordinate and its equilibrium value | | | in bold: the column of displacements
u | displacement from the equilibrium position | u = q - q_0 | | in Task 1 $u = \omega^2l_2/g$
V | potential energy | | J
T | kinetic energy | | J
m_e | effective mass | | | at the equilibrium position
M | mass matrix | | | symmetric, positive definite
K | stiffness matrix | | | symmetric
a | shape of a normal mode | | | determined up to a factor
a_r, a_s | shapes of modes $r$ and $s$ | | |
F | column of force amplitudes | | N
F_0 | amplitude of the rotor force | | N
\lambda | eigenvalue | \lambda = \omega^2 | s^{-2}
\eta_s, \eta_r | normal coordinate | | |
\ddot\eta_s | second derivative of the normal coordinate with respect to time | | |
d | differentiation symbol | | | $\frac{\mathrm d}{\mathrm dt}$: derivative with respect to time
\varphi | initial phase, in Example 3 the rotation of the body | | rad
l | length of the pendulum | | m
h | distance of the spring from the pivot | | m
g | gravitational acceleration | | m/s^2
\theta_1, \theta_2 | rotations of the pendulums or rotors | | rad
\Omega | angular frequency of the excitation | | s^{-1}
y | vertical displacement of the centre of mass | | m
x | horizontal position of a point relative to the centre of mass | | m
k_L, k_D | constants of the left and right springs | | N/m
\ddot\theta_1, \ddot\theta_2 | angular accelerations of the pendulums or rotors | | rad/s^2
J | moment of inertia of the body about the centre of mass | | kg\,m^2
J_1, J_2 | moments of inertia of the rotors | | kg\,m^2
k_t | torsional stiffness of the shaft | | N\,m/rad
v_0 | initial velocity of the trough | | m/s
x_2 | displacement of the middle trough | | m
q_i, \dot q_i | coordinate $i$ and its velocity | | |
R | Rayleigh quotient | | s^{-2} | upper bound for $\omega_1^2$
:::

<<RACUN
vrednost: sqrt(1000000/400) | 50
vrednost: sqrt((1000000+2*105000)/400) | 55
vrednost: 50/(2*pi) | 7.96
vrednost: 55/(2*pi) | 8.75
vrednost: pi/5 | 0.628
vrednost: 0.1/sqrt(0.1^2+0.105^2) | 0.690
vrednost: 0.349^2/16 | 0.00761
vrednost: 9.81/0.8 | 12.2625
vrednost: 2*2*0.16/(0.5*0.64) | 2
vrednost: sqrt(12.2625) | 3.502
vrednost: sqrt(14.2625) | 3.777
vrednost: pi/(sqrt(14.2625)-sqrt(12.2625)) | 11.43
resi: (2.6-2.4*z)*(0.2-0.2*z)-0.04=0 | z | 3/4, 4/3
vrednost: 100*sqrt(3/4) | 86.60
vrednost: 100*sqrt(4/3) | 115.47
enako: 240*1*1+20*4*(-3) | 0
vrednost: 1000*sqrt(3/4)*6/(2*pi) | 827.0
vrednost: 1000*sqrt(4/3)*6/(2*pi) | 1102.7
resi: (640-x)*(640-0.64*x)-192^2=0 | x | 520, 1120
vrednost: sqrt(520) | 22.80
vrednost: sqrt(1120) | 33.47
vrednost: 60*sqrt(1120)/(2*pi) | 319.6
enako: 1000*(-1.6)*0.4+640 | 0
vrednost: sqrt(2000000*(1/600+1/300)) | 100
vrednost: 100/(2*pi) | 15.92
resi: (5.4-u)*(1-u)-3=0 | u | 0.4, 6
vrednost: 2*pi/sqrt(0.4*9.81/3) | 5.494
vrednost: 2*pi/sqrt(6*9.81/3) | 1.4185
vrednost: 2*pi*sqrt(8/9.81) | 5.674
enako: 200*0.6*(-5)+600 | 0
resi: (2-x)*((2-x)^2-2)=0 | x | 2-sqrt(2), 2, 2+sqrt(2)
vrednost: sqrt(400*(2-sqrt(2))) | 15.307
vrednost: sqrt(800) | 28.284
vrednost: sqrt(400*(2+sqrt(2))) | 36.955
vrednost: 1000*sqrt(2)*0.4/4/sqrt(400*(2-sqrt(2))) | 9.239
vrednost: 1000*sqrt(2)*0.4/4/sqrt(400*(2+sqrt(2))) | 3.827
enako: 0.5*50*0.4^2 | 4
resi: a+b=200, a-2*b=800 | a, b | a=400, b=-200
resi: a+b=100, a-2*b=-800 | a, b | a=-200, b=300
vrednost: 9.81/7.502 | 1.3077
vrednost: (2.6-1.2+1.8)*10^6/(240+20*9) | 7619.0
vrednost: 3+pi/4 | 3.785
>>
