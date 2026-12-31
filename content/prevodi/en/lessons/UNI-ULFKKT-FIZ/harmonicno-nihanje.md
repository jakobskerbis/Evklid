---
izvirnik: 99ac876ae235
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Strike a tuning fork gently, then hard. The second tone is louder but has exactly the same pitch: even at the larger displacement the prongs make $440$ oscillations per second. At first sight this seems wrong, since at a larger displacement they have to travel a longer path. The puzzle is solved by the **harmonic** force: the farther the prong is displaced, the more strongly it is pulled back, so it is also faster and returns in the same time.

The same model describes the strings of musical instruments, the diaphragm of a loudspeaker, atoms oscillating along a bond (infrared spectra), the earthquake safety of buildings and the shock absorbers in a car. When we **damp** the oscillation, the tone of the tuning fork slowly dies away, and the model can calculate this too.

## Razlaga

Start with a single oscillator: you pull a weight on a spring downwards and release it. The spring pulls it back, the weight passes through the equilibrium position, stops on the other side and returns. We first break this example down into concepts, an equation and a solution, and then extend it to a pendulum on a string, to energy and to damping.

### A weight on a spring, step by step

**1. Basic concepts.** An oscillator moves about its **equilibrium position**, where the sum of the forces on it is zero. We denote the displacement from the equilibrium position by $x$. The largest displacement is the **amplitude** $x_0$. The **period** $t_0$ (in many textbooks $T$) is the time of one complete oscillation, the **frequency** is $\nu = 1/t_0$ (unit $\mathrm{Hz} = \mathrm{s^{-1}}$), and the **angular frequency** is $\omega = 2\pi\nu = 2\pi/t_0$.

**2. The harmonic force and the equation of oscillation.** **Definition.** Let a body of mass $m$ move along the $x$-axis, and let the only force acting on it in the direction of motion be one that is proportional to the displacement from the equilibrium position and directed towards it:

$$F = -kx, \qquad k > 0.$$

We call such a force a **harmonic force**, and motion under it **harmonic oscillation** (the body is a **harmonic oscillator**). By Newton's second law $m\ddot{x} = -kx$, or

$$\ddot{x} + \omega_0^2 x = 0, \qquad \omega_0 = \sqrt{\frac{k}{m}}.$$

**Theorem.** Every solution of this equation has the form

$$x(t) = x_0\cos(\omega_0 t + \delta),$$

where the amplitude $x_0 \ge 0$ and the **phase constant** $\delta$ are determined by the initial position $x(0)$ and the initial velocity $v(0)$ (the amplitude uniquely, and for $x_0 > 0$ also $\delta$ uniquely up to a multiple of $2\pi$):

$$x_0 = \sqrt{x(0)^2 + \left(\frac{v(0)}{\omega_0}\right)^2},$$

$$\cos\delta = \frac{x(0)}{x_0}, \qquad \sin\delta = -\frac{v(0)}{\omega_0 x_0}.$$

*Proof (sketch).* Differentiating twice gives $\ddot{x} = -\omega_0^2x_0\cos(\omega_0 t + \delta) = -\omega_0^2x$, so the function solves the equation. At $t = 0$ we have $x(0) = x_0\cos\delta$ and $v(0) = -\omega_0x_0\sin\delta$; squaring and adding gives $x_0$. That there are no other solutions follows from the uniqueness theorem for second-order linear equations (section “More precisely”).

**3. Velocity and acceleration.** Differentiation gives

$$v = \dot{x} = -\omega_0 x_0\sin(\omega_0 t + \delta), \qquad a = \ddot{x} = -\omega_0^2 x_0\cos(\omega_0 t + \delta) = -\omega_0^2 x.$$

The maximum speed $v_{\max} = \omega_0 x_0$ occurs at the equilibrium position, and the maximum acceleration $a_{\max} = \omega_0^2 x_0$ at the extreme positions, where the velocity is zero. The period $t_0 = 2\pi/\omega_0$ does not depend on the amplitude; this is characteristic of harmonic oscillation.

:::premisli
You strike the prong of a tuning fork harder, so that the amplitude doubles. What happens to the maximum speed of the prong and what to the pitch of the tone?
---
The maximum speed $v_{\max} = \omega_0 x_0$ doubles, but the period $t_0 = 2\pi/\omega_0$ does not change, because $\omega_0$ does not depend on $x_0$. The tone is louder but has the same pitch.
:::

### From the spring to the pendulum on a string

**4. The oscillator on a coil spring.** A spring with spring constant $k$ (unit $\mathrm{N/m}$) and a weight of mass $m$:

$$t_0 = 2\pi\sqrt{\frac{m}{k}}.$$

For a vertical spring the force of gravity only shifts the equilibrium position by $mg/k$ downwards; about the new equilibrium position the weight oscillates with the same period. The mass of the spring is neglected in this model.

If we hang the weight on two springs, it matters how they are connected. In a **parallel** connection (springs side by side) the extensions are equal and the forces add up, so $k = k_1 + k_2$ and the oscillator oscillates faster. In a **series** connection (one spring below the other) both carry the same force and the extensions add up, so $1/k = 1/k_1 + 1/k_2$ and the oscillator oscillates more slowly. Two identical springs have half the spring constant in series and twice the spring constant in parallel.

**5. The simple pendulum.** A point weight on a light inextensible string of length $l$. If the angular displacement is $\varphi$, the tangential component of the force of gravity is $-mg\sin\varphi$ and the arc is $s = l\varphi$, so the acceleration along the arc is $\ddot{s} = l\ddot{\varphi}$. Newton's second law along the arc gives

$$ml\ddot{\varphi} = -mg\sin\varphi.$$

For **small angular displacements** ($\varphi \lesssim 10^\circ$) we have $\sin\varphi \approx \varphi$ (in radians), and we get harmonic oscillation with

$$\omega_0 = \sqrt{\frac{g}{l}}, \qquad t_0 = 2\pi\sqrt{\frac{l}{g}}.$$

The period does not depend on the mass of the weight. At larger angular displacements the oscillation is still periodic but no longer exactly harmonic, and the period slowly increases with the amplitude.

:::premisli
On a spring a heavier weight oscillates more slowly. Why does the mass of the weight cancel for a simple pendulum?
---
The force that returns the weight is a part of the force of gravity, $mg\sin\varphi$, and is proportional to the mass, but the inertia $m$ on the left-hand side of the equation is also proportional to the mass. For a spring the force $kx$ does not depend on the mass, so there the mass remains in $t_0$.
:::

### Energy, damping and resonance

**6. The energy of oscillation.** In an oscillator on a spring the kinetic energy $\tfrac{1}{2}mv^2$ and the elastic energy $\tfrac{1}{2}kx^2$ are exchanged, while their sum is constant:

$$W = \tfrac{1}{2}mv^2 + \tfrac{1}{2}kx^2 = \tfrac{1}{2}kx_0^2 = \tfrac{1}{2}mv_{\max}^2.$$

*Proof.* We differentiate the sum with respect to time: $\dot{W} = mv\dot{v} + kx\dot{x} = v(m\ddot{x} + kx) = 0$, because by the equation of motion $m\ddot{x} + kx = 0$. The energy is therefore constant; at an extreme position $v = 0$ and $W = \tfrac{1}{2}kx_0^2$.

The energy is proportional to the **square of the amplitude**. From $\tfrac{1}{2}mv^2 + \tfrac{1}{2}kx^2 = \tfrac{1}{2}kx_0^2$ and $k/m = \omega_0^2$ we obtain the velocity at an arbitrary displacement: $v = \pm\omega_0\sqrt{x_0^2 - x^2}$.

**7. Damped oscillation.** In reality an oscillation slowly dies away because of friction and drag. At low speeds the drag force is proportional to the velocity, $F_u = -bv$. The equation of motion is

$$m\ddot{x} + b\dot{x} + kx = 0,$$

which after division by $m$ we write as

$$\ddot{x} + 2\beta\dot{x} + \omega_0^2 x = 0, \qquad \beta = \frac{b}{2m}.$$

The trial solution $x = e^{\lambda t}$ gives the characteristic equation $\lambda^2 + 2\beta\lambda + \omega_0^2 = 0$ with roots $\lambda = -\beta \pm \sqrt{\beta^2 - \omega_0^2}$. Depending on the size of the **damping coefficient** $\beta$ (the sign of the discriminant), we distinguish three cases:

- **underdamping** ($\beta < \omega_0$): $x(t) = x_0\,e^{-\beta t}\cos(\omega t + \delta)$ with $\omega = \sqrt{\omega_0^2 - \beta^2}$; the amplitude decays exponentially, and the energy as $e^{-2\beta t}$;
- **critical damping** ($\beta = \omega_0$): the body returns to the equilibrium position in the shortest time without oscillating;
- **overdamping** ($\beta > \omega_0$): the body creeps slowly, without oscillating, to the equilibrium position.

In underdamping the amplitude halves in the time $t_{1/2} = \ln 2/\beta$. Since usually $\beta \ll \omega_0$, the angular frequency hardly changes because of the damping. The energy always decreases, because the power of the drag force is $\dot{W} = F_uv = -bv^2 \le 0$.

**8. Forced oscillation and resonance (briefly).** If a force $F_0\cos\omega_vt$ acts on a damped oscillator, after a transient it oscillates with the angular frequency of the force and with the amplitude

$$x_0(\omega_v) = \frac{F_0/m}{\sqrt{(\omega_0^2 - \omega_v^2)^2 + 4\beta^2\omega_v^2}}.$$

If $\beta < \omega_0/\sqrt{2}$, the amplitude is largest at $\omega_v = \sqrt{\omega_0^2 - 2\beta^2}$, that is, close to $\omega_0$ (**resonance**), and the weaker the damping, the larger it is.

## Rešeni primeri

### Example 1 (easier)

A weight of mass $0.25\,\mathrm{kg}$ hangs on a coil spring with a spring constant of $40\,\mathrm{N/m}$. We displace the weight by $4.0\,\mathrm{cm}$ from the equilibrium position and release it. What are the period, the frequency, the maximum speed and the maximum acceleration?

**Podatki:** $m = 0.25\,\mathrm{kg}$, $k = 40\,\mathrm{N/m}$, $x_0 = 4.0\,\mathrm{cm} = 0.040\,\mathrm{m}$
**Iščemo:** $t_0$, $\nu$, $v_{\max}$, $a_{\max}$

:::formula
$\omega_0 = \sqrt{k/m}$, $t_0 = 2\pi/\omega_0$, $\nu = 1/t_0$, $v_{\max} = \omega_0 x_0$, $a_{\max} = \omega_0^2 x_0$
:::

**Rešitev:**

1. First the angular frequency, because all the other quantities follow from it: $\omega_0 = \sqrt{40\,\mathrm{N/m} / 0.25\,\mathrm{kg}} = \sqrt{160}\,\mathrm{s^{-1}} \approx 12.6\,\mathrm{s^{-1}}$.
2. $t_0 = 2\pi/12.65\,\mathrm{s^{-1}} \approx 0.497\,\mathrm{s}$, $\nu = 1/t_0 \approx 2.01\,\mathrm{Hz}$.
3. Maximum speed (at the equilibrium position): $v_{\max} = 12.65\,\mathrm{s^{-1}} \cdot 0.040\,\mathrm{m} \approx 0.506\,\mathrm{m/s}$.
4. The maximum acceleration is at an extreme position, where the force of the spring is largest: $a_{\max} = 160\,\mathrm{s^{-2}} \cdot 0.040\,\mathrm{m} = 6.4\,\mathrm{m/s^2}$.
5. Answer: the weight oscillates with a period of approximately $0.50\,\mathrm{s}$ (frequency $2.0\,\mathrm{Hz}$), the maximum speed is approximately $0.51\,\mathrm{m/s}$ and the maximum acceleration $6.4\,\mathrm{m/s^2}$.

### Example 2

A simple pendulum has a length of $1.20\,\mathrm{m}$. We displace the weight so that its horizontal displacement is $5.0\,\mathrm{cm}$ and release it. What is the period and what is the maximum speed of the weight? Take $g = 9.81\,\mathrm{m/s^2}$.

**Podatki:** $l = 1.20\,\mathrm{m}$, $x_0 = 5.0\,\mathrm{cm} = 0.050\,\mathrm{m}$ (small angular displacement), $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the period $t_0$ and the maximum speed $v_{\max}$

:::formula
$\omega_0 = \sqrt{g/l}$, $t_0 = 2\pi\sqrt{l/g}$, $v_{\max} = \omega_0 x_0$
:::

**Rešitev:**

1. The angular displacement is small: $\varphi_0 \approx 0.050/1.20 \approx 0.042\,\mathrm{rad} \approx 2.4^\circ$, so the harmonic approximation holds.
2. Since $\sin\varphi \approx \varphi$ holds, $\omega_0 = \sqrt{9.81/1.20}\,\mathrm{s^{-1}} \approx 2.86\,\mathrm{s^{-1}}$.
3. $t_0 = 2\pi/2.859\,\mathrm{s^{-1}} \approx 2.20\,\mathrm{s}$.
4. At a small angular displacement the arc is almost equal to the horizontal displacement, so $v_{\max} = 2.859\,\mathrm{s^{-1}} \cdot 0.050\,\mathrm{m} \approx 0.143\,\mathrm{m/s}$.
5. Check with energy: the rise of the weight is $h = l(1 - \cos\varphi_0) \approx l\varphi_0^2/2 \approx 1.04\,\mathrm{mm}$, $v = \sqrt{2gh} \approx 0.143\,\mathrm{m/s}$. ✓
6. Answer: the period is approximately $2.20\,\mathrm{s}$ and the maximum speed approximately $0.14\,\mathrm{m/s}$.

### Example 3 (harder)

A weight of mass $0.50\,\mathrm{kg}$ oscillates in air on a spring with a spring constant of $50\,\mathrm{N/m}$. In $8.0\,\mathrm{s}$ the amplitude decreases from $10\,\mathrm{cm}$ to $5.0\,\mathrm{cm}$. What are the damping coefficient and the drag coefficient $b$? How many oscillations does the weight make in this time, how much mechanical energy is converted to the internal energy of the air in this time, and after what time is the amplitude only $1\,\%$ of the initial one? What would the drag coefficient have to be for the damping to be critical?

**Podatki:** $m = 0.50\,\mathrm{kg}$, $k = 50\,\mathrm{N/m}$, $x_0 = 10\,\mathrm{cm}$, after $t_1 = 8.0\,\mathrm{s}$ the amplitude is $5.0\,\mathrm{cm}$, drag $F_u = -bv$
**Iščemo:** $\beta$, $b$, the number of oscillations in $8.0\,\mathrm{s}$, the energy loss $\Delta W$, the time $t_2$ when the amplitude is $1\,\%$ of the initial one, the drag coefficient $b_k$ for critical damping

:::formula
Amplitude $x_0e^{-\beta t}$, $\beta = b/(2m)$, $\omega = \sqrt{\omega_0^2 - \beta^2}$, $t_0 = 2\pi/\omega$, $W = \tfrac{1}{2}kx_0^2$, critical damping at $\beta = \omega_0$
:::

**Rešitev:**

1. The amplitude decays as $x_0e^{-\beta t}$ and halves in $t_1$, so from $e^{-\beta t_1} = 1/2$ it follows that $\beta = \ln 2/t_1 = 0.693/8.0\,\mathrm{s} \approx 0.0866\,\mathrm{s^{-1}}$.
2. Drag coefficient: $b = 2m\beta = 2 \cdot 0.50\,\mathrm{kg} \cdot 0.0866\,\mathrm{s^{-1}} \approx 0.0866\,\mathrm{kg/s}$.
3. Natural angular frequency: $\omega_0 = \sqrt{50/0.50}\,\mathrm{s^{-1}} = 10\,\mathrm{s^{-1}}$. Since $\beta \ll \omega_0$, we have $\omega = \sqrt{100 - 0.0075}\,\mathrm{s^{-1}} \approx 10.0\,\mathrm{s^{-1}}$ and $t_0 \approx 0.628\,\mathrm{s}$.
4. The number of oscillations in $8.0\,\mathrm{s}$ (the time divided by the period): $8.0/0.628 \approx 12.7$.
5. The energy is proportional to the square of the amplitude: at the beginning $W_1 = \tfrac{1}{2} \cdot 50\,\mathrm{N/m} \cdot (0.10\,\mathrm{m})^2 = 0.25\,\mathrm{J}$, and after $8.0\,\mathrm{s}$ $\tfrac{1}{2} \cdot 50 \cdot 0.050^2\,\mathrm{J} = 0.0625\,\mathrm{J}$. The drag force converts $\Delta W = 0.25 - 0.0625 \approx 0.19\,\mathrm{J}$.
6. An amplitude of $1\,\%$: $e^{-\beta t_2} = 0.01$, so $t_2 = \ln 100/\beta = 4.605/0.0866\,\mathrm{s} \approx 53\,\mathrm{s}$.
7. Critical damping requires $\beta = \omega_0$, so $b_k = 2m\omega_0 = 2 \cdot 0.50\,\mathrm{kg} \cdot 10\,\mathrm{s^{-1}} = 10\,\mathrm{kg/s}$, which is approximately $115$ times the actual $b$.
8. Answer: the damping coefficient is approximately $0.087\,\mathrm{s^{-1}}$ and the drag coefficient approximately $0.087\,\mathrm{kg/s}$; in $8.0\,\mathrm{s}$ the weight makes approximately $12.7$ oscillations and loses approximately $0.19\,\mathrm{J}$ (three quarters) of its energy, and the amplitude falls to $1\,\%$ after approximately $53\,\mathrm{s}$. For critical damping we would need $b_k = 10\,\mathrm{kg/s}$, for example a weight in viscous oil.

### Example 4: your turn

The diaphragm of a woofer together with its coil has a mass of $20\,\mathrm{g}$, and the elastic suspension pulls it back with a spring constant of $2000\,\mathrm{N/m}$. At what frequency does the loudspeaker oscillate most readily by itself, and what are the maximum speed and the maximum acceleration of the diaphragm when it oscillates with an amplitude of $2.0\,\mathrm{mm}$?

**Podatki:** $m = 20\,\mathrm{g} = 0.020\,\mathrm{kg}$, $k = 2000\,\mathrm{N/m}$, $x_0 = 2.0\,\mathrm{mm} = 0.0020\,\mathrm{m}$
**Iščemo:** the natural frequency $\nu_0$, $v_{\max}$, $a_{\max}$

:::formula
$\omega_0 = \sqrt{k/m}$, $\nu_0 = \omega_0/(2\pi)$, $v_{\max} = \omega_0 x_0$, $a_{\max} = \omega_0^2 x_0$
:::

**Rešitev:**

1. The diaphragm with its suspension is an oscillator on a spring, so $\omega_0 = \sqrt{2000/0.020}\,\mathrm{s^{-1}} = \sqrt{100\,000}\,\mathrm{s^{-1}} \approx 316\,\mathrm{s^{-1}}$.
2. Natural frequency: $\nu_0 = 316/(2\pi)\,\mathrm{Hz} \approx 50.3\,\mathrm{Hz}$, a deep bass.
3. Calculate $v_{\max}$ and $a_{\max}$ yourself, then check:

:::premisli
What are $v_{\max}$ and $a_{\max}$ of the diaphragm? How many times larger is $a_{\max}$ than $g$?
---
$v_{\max} = 316\,\mathrm{s^{-1}} \cdot 0.0020\,\mathrm{m} \approx 0.63\,\mathrm{m/s}$, $a_{\max} = 100\,000\,\mathrm{s^{-2}} \cdot 0.0020\,\mathrm{m} = 200\,\mathrm{m/s^2}$, which is approximately $20$ times $g$.
:::

## Pogoste napake

- **Degrees in $\sin\varphi \approx \varphi$.** The approximation holds only if the angle is in radians. In $\cos(\omega_0 t + \delta)$, too, the calculator must be set to radians.
- **Mixing up $\omega$ and $\nu$.** $\omega = 2\pi\nu$. The formula $t_0 = 2\pi\sqrt{m/k}$ already contains the factor $2\pi$; do not divide by it again.
- **A period that depends on the amplitude.** In harmonic oscillation it does not. For a simple pendulum the dependence is noticeable only at large angular displacements.
- **Mass for a simple pendulum.** The period of a simple pendulum does not depend on the mass of the weight, whereas an oscillator on a spring oscillates more slowly with a larger mass.
- **The maximum speed at an extreme position.** At an extreme position the velocity is zero and the acceleration is largest. At the equilibrium position it is the other way round.
- **Damping and energy.** The amplitude decays as $e^{-\beta t}$, but the energy as $e^{-2\beta t}$. When the amplitude halves, only a quarter of the energy remains.

## Povzetek

- Harmonic oscillation: $F = -kx$, $\ddot{x} + \omega_0^2x = 0$, $x = x_0\cos(\omega_0 t + \delta)$.
- $v_{\max} = \omega_0x_0$ (at the equilibrium position), $a_{\max} = \omega_0^2x_0$ (at an extreme position); $t_0 = 2\pi/\omega_0$, $\nu = 1/t_0$.
- Spring: $t_0 = 2\pi\sqrt{m/k}$; simple pendulum (small angular displacements): $t_0 = 2\pi\sqrt{l/g}$.
- Energy: $W = \tfrac{1}{2}kx_0^2 = \tfrac{1}{2}mv_{\max}^2$, proportional to the square of the amplitude.
- Damping: $\ddot{x} + 2\beta\dot{x} + \omega_0^2x = 0$; underdamping: amplitude $\propto e^{-\beta t}$, $\omega = \sqrt{\omega_0^2 - \beta^2}$; critical at $\beta = \omega_0$.

## Za izpit

You must be able to state:

- the definition of the harmonic force and of harmonic oscillation, the equation $\ddot{x} + \omega_0^2x = 0$ and the theorem on its solution, including the calculation of $x_0$ and $\delta$ from the initial position and velocity;
- the derivation of $t_0 = 2\pi\sqrt{m/k}$ and $t_0 = 2\pi\sqrt{l/g}$ with the condition of small angular displacements ($\sin\varphi \approx \varphi$, angle in radians);
- the derivation of the spring constant for series and parallel connections of springs;
- the proof of the conservation of energy of an undamped oscillator and the derivation of $v = \pm\omega_0\sqrt{x_0^2 - x^2}$;
- the equation of damped oscillation, the characteristic equation, the three kinds of damping with their conditions, and the decay of the amplitude ($e^{-\beta t}$) and of the energy ($e^{-2\beta t}$).

### Problem 1

Two springs with spring constants $k_1 = 60\,\mathrm{N/m}$ and $k_2 = 30\,\mathrm{N/m}$ are connected in series; the upper one is fixed to the ceiling, and on the lower one we hang a weight of mass $0.40\,\mathrm{kg}$. (a) By how much is each spring extended when the weight is at rest? (b) We displace the weight so that at $t = 0$ it is $3.0\,\mathrm{cm}$ below the equilibrium position and moving upwards with a speed of $0.25\,\mathrm{m/s}$. What are the period and the amplitude, and at what time is the weight at its highest position for the first time? (c) What are the largest and the smallest force in the upper spring, and are the springs under tension the whole time? Neglect the masses of the springs and drag, $g = 9.81\,\mathrm{m/s^2}$.

**Rešitev:**

1. Series connection: $1/k = 1/60 + 1/30 = 3/60\,\mathrm{m/N}$, so $k = 20\,\mathrm{N/m}$.
2. Both springs carry the same force $mg = 0.40 \cdot 9.81\,\mathrm{N} \approx 3.92\,\mathrm{N}$, so $\Delta l_1 = 3.924/60\,\mathrm{m} \approx 6.5\,\mathrm{cm}$ and $\Delta l_2 = 3.924/30\,\mathrm{m} \approx 13.1\,\mathrm{cm}$; together $mg/k \approx 19.6\,\mathrm{cm}$.
3. $\omega_0 = \sqrt{20/0.40}\,\mathrm{s^{-1}} = \sqrt{50}\,\mathrm{s^{-1}} \approx 7.07\,\mathrm{s^{-1}}$, $t_0 = 2\pi/7.071\,\mathrm{s} \approx 0.889\,\mathrm{s}$.
4. We direct the $x$-axis downwards, with the origin at the equilibrium position: $x(0) = 0.030\,\mathrm{m}$, $v(0) = -0.25\,\mathrm{m/s}$. Amplitude: $x_0 = \sqrt{0.030^2 + (0.25/7.071)^2}\,\mathrm{m} = \sqrt{0.00215}\,\mathrm{m} \approx 0.0464\,\mathrm{m}$.
5. Phase constant: $\cos\delta = x(0)/x_0 = 0.030/0.04637 \approx 0.647$, $\sin\delta = -v(0)/(\omega_0x_0) = 0.25/(7.071 \cdot 0.04637) \approx 0.762$, so $\delta \approx 0.867\,\mathrm{rad}$.
6. The highest position is $x = -x_0$, which requires $\omega_0t + \delta = \pi$: $t = (\pi - 0.867)/7.071\,\mathrm{s} \approx 0.322\,\mathrm{s}$.
7. The force in the springs is $F = k(mg/k + x) = mg + kx$: largest at the lowest position, $F_{\max} = 3.924 + 20 \cdot 0.04637 \approx 4.85\,\mathrm{N}$, and smallest at the highest, $F_{\min} = 3.924 - 0.927 \approx 3.00\,\mathrm{N}$.
8. Answer: at rest the springs are extended by $6.5\,\mathrm{cm}$ and $13.1\,\mathrm{cm}$; the weight oscillates with $t_0 \approx 0.89\,\mathrm{s}$ and an amplitude of $4.6\,\mathrm{cm}$ and is at its highest position for the first time at $t \approx 0.32\,\mathrm{s}$. The force in the springs varies between $3.0\,\mathrm{N}$ and $4.9\,\mathrm{N}$; since it is positive the whole time, the springs are under tension the whole time and the model holds.

### Problem 2

State precisely when an oscillation is harmonic, and for an undamped oscillator on a spring prove that the sum of the kinetic and elastic energies is constant; from this derive the velocity as a function of the displacement. Justify whether a simple pendulum is a harmonic oscillator at an arbitrary angular displacement, and derive its period at small angular displacements.

**Rešitev:**

1. An oscillation is harmonic if the body is acted on by a force $F = -kx$ with $k > 0$, proportional to the displacement from the equilibrium position and directed towards it; then $\ddot{x} + \omega_0^2x = 0$ holds with $\omega_0 = \sqrt{k/m}$.
2. The energy $W = \tfrac{1}{2}m\dot{x}^2 + \tfrac{1}{2}kx^2$ has the derivative $\dot{W} = \dot{x}(m\ddot{x} + kx) = 0$, so it is constant. At an extreme position $\dot{x} = 0$, so $W = \tfrac{1}{2}kx_0^2$.
3. From $\tfrac{1}{2}mv^2 = \tfrac{1}{2}k(x_0^2 - x^2)$ it follows that $v = \pm\omega_0\sqrt{x_0^2 - x^2}$.
4. For a simple pendulum the tangential component of the force of gravity is $-mg\sin\varphi$ and the arc is $s = l\varphi$, so $ml\ddot{\varphi} = -mg\sin\varphi$. The restoring force is proportional to $\sin\varphi$, not to the arc $s$, so at an arbitrary angular displacement the oscillation is **not** harmonic; a consequence is that the period increases with the amplitude.
5. At small angular displacements $\sin\varphi \approx \varphi$ (angle in radians; at $10^\circ$ the error is about $0.5\,\%$). The equation becomes $\ddot{\varphi} + (g/l)\varphi = 0$, which has the form from point 1.
6. Answer: at small angular displacements $\omega_0 = \sqrt{g/l}$ and $t_0 = 2\pi\sqrt{l/g}$, independent of the mass and the amplitude; at large angular displacements the pendulum oscillates periodically but not harmonically.

## Drugače: Na sliki

Harmonic oscillation is the **shadow of uniform circular motion**. Imagine a small ball moving uniformly with angular velocity $\omega_0$ around a circle of radius $x_0$, and its shadow on a wall:

:::risba skica
opis: A circle of radius x₀ and a small ball on it at the angle ω₀t = 60°. A vertical dashed line drops from the ball to the x-axis below the circle, where its shadow is at x = x₀ cos ω₀t. The points −x₀, 0 and x₀ are marked on the axis; the shadow oscillates between −x₀ and x₀.
območje: -3; -3,6 .. 3,6; 2,8
krog: 0; 0 | 2
črta: 0; 0 -> 1; 1,73 | siva
napis: 0,35; 1,05 | x_0 | levo
napis: 0,62; 0,27 | ω_0t
črta: 0; 0 -> 2; 0 | siva črtkano
črta: 1; 1,73 -> 1; -2,6 | črtkano
puščica: 1,6; 2,2 -> 0,4; 2,5
napis: 1,75; 2,2 | circular motion | desno
črta: -2,6; -2,6 -> 2,8; -2,6 | puščica
napis: 3,1; -2,6 | x | desno
črta: -2; -2,5 -> -2; -2,7
črta: 0; -2,5 -> 0; -2,7
črta: 2; -2,5 -> 2; -2,7
napis: -2; -3,1 | −x_0
napis: 0; -3,1 | 0
napis: 2; -3,1 | x_0
točka: 1; 1,73 | ball | desno | modra
točka: 0; 0 | | |
točka: 1; -2,6 | shadow | nad desno | oranžna
podnapis: The shadow of the ball on the x-axis is at x = x₀ cos ω₀t
:::

When the ball goes round the circle once, the shadow makes one complete oscillation. The projection of the position is $x_0\cos\omega_0 t$, the projection of the velocity $-\omega_0x_0\sin\omega_0 t$ and the projection of the radial acceleration $-\omega_0^2x$. This picture makes it clear why the shadow is fastest in the middle and stops at the extreme positions.

The graph of damped oscillation is a cosine curve bounded above and below by the exponential envelopes $\pm x_0e^{-\beta t}$. In critical damping the curve (if we release the body from rest) falls towards zero only once, without crossing it.

## Drugače: Uporaba v stroki

**Infrared spectroscopy.** At small displacements the bond between two atoms behaves like a spring. For $\mathrm{HCl}$ the force constant of the bond is about $516\,\mathrm{N/m}$, the reduced mass $\mu = m_\mathrm{H}m_\mathrm{Cl}/(m_\mathrm{H} + m_\mathrm{Cl}) \approx 1.63 \cdot 10^{-27}\,\mathrm{kg}$ and the frequency $\nu = \frac{1}{2\pi}\sqrt{k/\mu} \approx 9.0 \cdot 10^{13}\,\mathrm{Hz}$ (infrared). When $\mathrm{H}$ is replaced by deuterium, $k$ does not change but $\mu$ almost doubles, so the band shifts to about $1/\sqrt{2}$ of the original frequency; by isotopic substitution spectroscopists find out which band belongs to which bond.

**The atomic force microscope (AFM).** The cantilever is a spring with $k$ between approximately $0.1$ and $40\,\mathrm{N/m}$. Its $k$ is calibrated from thermal noise: by the equipartition theorem the mean elastic energy is $\tfrac{1}{2}k\langle x^2\rangle = \tfrac{1}{2}k_BT$ ($k_B$ is the Boltzmann constant, $T$ the temperature). In dynamic mode the cantilever is driven close to resonance; the force on the tip shifts the resonance frequency, and the shift gives an image of the surface.

**The quartz crystal microbalance and sensors.** A quartz crystal oscillates with a sharp resonance (a few $\mathrm{MHz}$). When a thin layer is adsorbed on it, the frequency falls; in this way nanograms of substance are measured in thin layers and biosensors.

**Vibration isolation.** Analytical balances, microscopes and laser tables stand on supports with a low natural frequency (about $1\,\mathrm{Hz}$) and moderate damping, which limits the oscillation at resonance: vibrations of the building with frequencies well above the natural frequency of the support are transmitted greatly weakened. Machines and centrifuges, by contrast, are run quickly through their resonance frequency.

## Drugače: Korak za korakom s številkami

A weight of mass $0.20\,\mathrm{kg}$ hangs on a spring with $k = 20\,\mathrm{N/m}$. At $t = 0$ it is $3.0\,\mathrm{cm}$ from the equilibrium position and moving with a speed of $0.40\,\mathrm{m/s}$ away from it (in the direction of the displacement, so $v(0) > 0$). What is the amplitude?

1. **Angular frequency:** $\omega_0 = \sqrt{20/0.20}\,\mathrm{s^{-1}} = 10\,\mathrm{s^{-1}}$.
2. **Energy at $t = 0$:** $W = \tfrac{1}{2} \cdot 20 \cdot 0.030^2 + \tfrac{1}{2} \cdot 0.20 \cdot 0.40^2 = 0.0090 + 0.016 = 0.025\,\mathrm{J}$.
3. **Amplitude from the energy:** $\tfrac{1}{2}kx_0^2 = 0.025\,\mathrm{J}$, so $x_0 = \sqrt{2 \cdot 0.025/20}\,\mathrm{m} = 0.050\,\mathrm{m}$.
4. **Check with the formula:** $x_0 = \sqrt{x(0)^2 + (v(0)/\omega_0)^2} = \sqrt{0.030^2 + 0.040^2}\,\mathrm{m} = 0.050\,\mathrm{m}$. ✓
5. **Maximum speed:** $v_{\max} = \omega_0x_0 = 10 \cdot 0.050\,\mathrm{m/s} = 0.50\,\mathrm{m/s}$.
6. **Phase constant** (for $x = x_0\cos(\omega_0t + \delta)$): $\cos\delta = 0.030/0.050 = 0.60$ and $\sin\delta = -v(0)/(\omega_0x_0) = -0.80$, so $\delta \approx -0.93\,\mathrm{rad}$.

## Drugače: Bolj natančno

**The solution of the equation of oscillation.** The equation $\ddot{x} + \omega_0^2x = 0$ is linear with constant coefficients. The trial solution $x = e^{\lambda t}$ gives the characteristic equation $\lambda^2 + \omega_0^2 = 0$ with solutions $\lambda = \pm i\omega_0$. The real general solution is $x = A\cos\omega_0t + B\sin\omega_0t = x_0\cos(\omega_0t + \delta)$ with $x_0 = \sqrt{A^2 + B^2}$. The constants are determined by the initial conditions $x(0) = A$ and $\dot{x}(0) = B\omega_0$; by the uniqueness theorem there is only one solution with these conditions.

**Damped oscillation.** For $\ddot{x} + 2\beta\dot{x} + \omega_0^2x = 0$ the characteristic equation is $\lambda^2 + 2\beta\lambda + \omega_0^2 = 0$, so $\lambda = -\beta \pm \sqrt{\beta^2 - \omega_0^2}$. For $\beta < \omega_0$ the roots are complex, $\lambda = -\beta \pm i\omega$, and the solution is $x_0e^{-\beta t}\cos(\omega t + \delta)$. For $\beta = \omega_0$ there is a double root and $x = (A + Bt)e^{-\beta t}$. For $\beta > \omega_0$ both roots are real and negative, so the solution is a sum of two decaying exponential functions without oscillation. The power of the drag force is $P = F_uv = -bv^2$, so $\mathrm{d}W/\mathrm{d}t = -bv^2 \le 0$.

**The simple pendulum at large angular displacements.** From the conservation of energy $\tfrac{1}{2}ml^2\dot{\varphi}^2 = mgl(\cos\varphi - \cos\varphi_0)$ we obtain the exact period as an elliptic integral. Expansion gives

$$t_0 = 2\pi\sqrt{\frac{l}{g}}\left(1 + \frac{\varphi_0^2}{16} + \dots\right).$$

At $\varphi_0 = 20^\circ$ ($0.35\,\mathrm{rad}$) the correction is less than $1\,\%$.

**The physical pendulum.** A rigid body oscillating about a horizontal axis at a distance $d$ from its centre of mass has the equation $J\ddot{\varphi} = -mgd\sin\varphi$ and, at small angular displacements, $t_0 = 2\pi\sqrt{J/(mgd)}$. For a point mass $J = ml^2$ and $d = l$, which gives the formula for the simple pendulum.

**Why harmonic oscillation is so general.** We expand the potential energy about a minimum at $x = 0$ in a Taylor series: $W_p(x) \approx W_p(0) + \tfrac{1}{2}W_p''(0)x^2$, because $W_p'(0) = 0$. The force $F = -W_p'(x) \approx -W_p''(0)x$ is, to a first approximation, harmonic with $k = W_p''(0)$ if $W_p''(0) > 0$.

## Preveri se

? We increase the mass of a weight on a spring to four times its value. How does the period change?
- It increases by a factor of four.
~ The period is not proportional to the mass but to the square root of the mass: it is under the root in $t_0 = 2\pi\sqrt{m/k}$.
+ It increases by a factor of two.
- It stays the same.
~ Independence of the mass holds for a simple pendulum; for a spring the same force $kx$ accelerates a larger mass, so it oscillates more slowly.
> $t_0 = 2\pi\sqrt{m/k}$, so the period is proportional to $\sqrt{m}$; $\sqrt{4} = 2$.

? The position of an oscillator is $x = 0.10\,\mathrm{m}\cdot\cos(4.0\,\mathrm{s^{-1}}\cdot t)$. What is the maximum speed?
- $0.10\,\mathrm{m/s}$
~ This is the amplitude $x_0$ with the wrong unit; you must also multiply it by the angular frequency $\omega_0$.
- $1.6\,\mathrm{m/s}$
~ This is $\omega_0^2x_0$, that is, the maximum acceleration in $\mathrm{m/s^2}$, not the speed.
+ $0.40\,\mathrm{m/s}$
> $v_{\max} = \omega_0x_0 = 4.0\,\mathrm{s^{-1}} \cdot 0.10\,\mathrm{m} = 0.40\,\mathrm{m/s}$. $1.6$ is the maximum acceleration in $\mathrm{m/s^2}$.

? What is the period of a simple pendulum of length $1.0\,\mathrm{m}$ ($g = 9.81\,\mathrm{m/s^2}$)?
+ $2.0\,\mathrm{s}$
- $0.32\,\mathrm{s}$
~ This is only $\sqrt{l/g}$; the factor $2\pi$ has been forgotten.
- $1.0\,\mathrm{s}$
~ This is the time of half an oscillation (from one extreme position to the other); the period is the time of a complete oscillation there and back.
> $t_0 = 2\pi\sqrt{1.0/9.81}\,\mathrm{s} \approx 2.0\,\mathrm{s}$. $0.32\,\mathrm{s}$ is $\sqrt{l/g}$ without the factor $2\pi$.

? The amplitude of an underdamped oscillator halves. What fraction of its initial energy is left?
- A half.
~ The energy is not proportional to the amplitude but to its square, $W = \tfrac{1}{2}kx_0^2$.
+ A quarter.
- An eighth.
~ An eighth would be $(1/2)^3$; the energy depends on the square of the amplitude, not on the cube.
> The energy is proportional to the square of the amplitude: $(1/2)^2 = 1/4$.

? A tuning fork for the note A oscillates at $440\,\mathrm{Hz}$. Which quantity does this figure give?
- The period.
~ The period is the time of one oscillation, here $1/440\,\mathrm{s} \approx 2.3\,\mathrm{ms}$; it is measured in seconds, not in hertz.
+ The frequency.
- The angular frequency.
~ The angular frequency is $2\pi$ times larger, $\omega = 2\pi\nu \approx 2760\,\mathrm{s^{-1}}$.
> The frequency $\nu = 1/t_0$ is the number of oscillations per second, unit $\mathrm{Hz} = \mathrm{s^{-1}}$.

:::simboli
F | force of the spring (restoring force) | F = -kx | N
k | spring constant | | N/m
x | displacement from the equilibrium position | x(t) = x_0\cos(\omega_0 t + \delta) | m
x_0 | amplitude | | m | the largest displacement
\omega_0 | natural angular frequency | \omega_0 = \sqrt{\frac{k}{m}} | s^{-1} | for a simple pendulum ω₀ = √(g/l)
\omega | angular frequency of the damped oscillation | \omega = \sqrt{\omega_0^2 - \beta^2} | s^{-1}
m | mass of the weight | | kg
t | time | | s
\delta | phase constant | | rad | determined by the initial position and velocity
\dot{x} | velocity (derivative of the displacement with respect to time) | \dot{x} = \frac{\mathrm{d}x}{\mathrm{d}t} | m/s
v | velocity of the weight | v = \dot{x} = -\omega_0 x_0\sin(\omega_0 t + \delta) | m/s
v_{\max} | maximum speed | v_{\max} = \omega_0 x_0 | m/s | at the equilibrium position
a | acceleration of the weight | a = \ddot{x} = -\omega_0^2 x | m/s^2
a_{\max} | maximum acceleration | a_{\max} = \omega_0^2 x_0 | m/s^2 | at the extreme positions
t_0 | period | t_0 = \frac{2\pi}{\omega_0} | s | in many textbooks T
\nu | frequency | \nu = \frac{1}{t_0} | Hz
\nu_0 | natural frequency | \nu_0 = \frac{\omega_0}{2\pi} | Hz
l | length of the pendulum string | | m
\varphi | angular displacement of the pendulum from the vertical | | rad
\varphi_0 | amplitude of the angular displacement (the largest angular displacement) | | rad
g | acceleration due to gravity | | m/s^2 | 9{,}81 m/s²
W | energy of oscillation | W = \tfrac{1}{2}kx_0^2 = \tfrac{1}{2}mv_{\max}^2 | J
b | drag coefficient | | kg/s | drag force F_u = -bv
\beta | damping coefficient | \beta = \frac{b}{2m} | s^{-1}
e | base of the natural logarithm | | – | e ≈ 2{,}718
:::
