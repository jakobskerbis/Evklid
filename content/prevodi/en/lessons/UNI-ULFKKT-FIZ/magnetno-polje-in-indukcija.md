---
izvirnik: e3bca12b1f98
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A classmate claims: “If I push a strong magnet into a coil and leave it there, a light-emitting diode connected to the ends of the coil will glow for as long as the magnet is inside.” An experiment refutes this: the diode flashes only for a moment, while the magnet is moving. A current creates a magnetic field, a magnetic field acts on moving charges, and a **changing** magnetic field induces a voltage in a conductor. These three phenomena are the basis of the electric motor, the generator and the transformer, and also of the **mass spectrometer** and **nuclear magnetic resonance** (NMR) in chemistry.

## Razlaga

**1. Magnetic flux density.** We describe a magnetic field by the **magnetic flux density** vector $\vec{B}$. The unit is the **tesla**, $1\,\mathrm{T} = 1\,\mathrm{V\,s/m^2}$. The Earth's field is about $50\,\mu\mathrm{T}$, a fridge magnet about $10\,\mathrm{mT}$, a strong neodymium magnet up to about $1\,\mathrm{T}$ at its surface, and the magnet in an MRI scanner $1.5$ to $3\,\mathrm{T}$. We picture the field using **field lines**, which are always closed: there are no magnetic “charges” (isolated poles).

**2. The Lorentz force.** A charge $q$ moving with velocity $\vec{v}$ in a magnetic field experiences the force

$$\vec{F} = q\,\vec{v} \times \vec{B}, \qquad F = |q|vB\sin\theta.$$

The force is perpendicular to the velocity and to the field; its direction is given by the right-hand rule (for a negative charge it is opposite). A charge moving parallel to the field experiences no force. Since the force is perpendicular to the velocity, it **does no work** (its power is $P = \vec{F} \cdot \vec{v} = q(\vec{v} \times \vec{B}) \cdot \vec{v} = 0$): it changes the direction of the velocity but not its magnitude. If both an electric and a magnetic field are present, the total force is $\vec{F} = q(\vec{E} + \vec{v} \times \vec{B})$.

**3. Circular motion of a charge.** Let the charge enter a uniform field perpendicularly and let no other forces act. Then the force has constant magnitude $|q|vB$ and is always perpendicular to the velocity, so the charge undergoes uniform circular motion. The force is centripetal, $|q|vB = mv^2/r$, and from this and $\omega = v/r$ it follows that

$$r = \frac{mv}{|q|B}, \qquad \omega = \frac{|q|B}{m}.$$

The angular frequency (**cyclotron frequency**) does not depend on the speed. The cyclotron and the mass spectrometer are based on this motion: ions with the same energy and charge but different masses trace circles of different radii.

:::premisli
A proton and an electron with equal speeds enter the same uniform field perpendicularly. Which one traces the smaller circle, and in which directions do they circulate?
---
The electron. The charges are equal in magnitude, but the electron's mass is about $1836$ times smaller, so by $r = mv/(|q|B)$ its radius is smaller by the same factor. They circulate in opposite directions, because their charges have opposite signs.
:::

**4. The force on a current-carrying conductor.** A current consists of moving charges, so a straight conductor of length $l$ carrying a current $I$ in a field $\vec{B}$ experiences the force

$$\vec{F} = I\,\vec{l} \times \vec{B}, \qquad F = IlB\sin\theta,$$

where $\vec{l}$ points in the direction of the current; this holds for a straight conductor in a uniform field. *Derivation:* a conductor of cross-section $S$ contains $n$ carriers of the elementary charge $e_0$ per unit volume, travelling with average velocity $v_d$, so $I = ne_0v_dS$. The total force on $nSl$ carriers is $nSl\,e_0v_dB\sin\theta = IlB\sin\theta$. A current loop in a field experiences a torque; the electric motor and the moving-coil ammeter are based on this.

**5. Ampère's law.** A current creates a magnetic field. Let the currents be steady (constant in time). Then for every closed path **Ampère's law** holds:

$$\oint\vec{B} \cdot \mathrm{d}\vec{s} = \mu_0I,$$

where $I$ is the total current through the surface enclosed by the path and $\mu_0 = 4\pi \cdot 10^{-7}\,\mathrm{V\,s/(A\,m)}$ is the **magnetic constant** (permeability of free space). The law is useful when the field has a high degree of symmetry.

- **Long straight conductor.** The field lines are circles around the conductor; by symmetry $B$ has the same magnitude everywhere on a circle of radius $r$ and is tangential to it, so $B \cdot 2\pi r = \mu_0I$, hence
$$B = \frac{\mu_0I}{2\pi r}.$$
Direction: with the thumb of your right hand in the direction of the current, your fingers show the direction of the field lines.
- **Long solenoid** with $N$ turns over a length $l$. Inside, the field is uniform and parallel to the axis; outside it is almost zero. A rectangular path with one side of length $x$ inside encloses $Nx/l$ turns. Only the inner side contributes to the integral ($Bx$): outside, the field is negligible, and on the sides perpendicular to the axis $\vec{B}$ is perpendicular to the path. From $Bx = \mu_0NIx/l$ it follows that
$$B = \frac{\mu_0NI}{l}.$$

The field at the centre of a circular loop of radius $R$ is $B = \mu_0I/(2R)$; we calculate this using the Biot-Savart law, because Ampère's law is not sufficient here.

**6. The force between parallel conductors.** At the position of conductor 2, conductor 1 creates the field $\mu_0I_1/(2\pi r)$, which acts on conductor 2 with the force $F/l = \mu_0I_1I_2/(2\pi r)$. Conductors with currents in the same direction attract each other; those with currents in opposite directions repel.

**7. Magnetic flux.** The **magnetic flux** through a surface of area $S$ in a uniform field is

$$\Phi_m = BS\cos\theta = \vec{B} \cdot \vec{S},$$

where $\theta$ is the angle between the field and the normal to the surface. The unit is the **weber**, $1\,\mathrm{Wb} = 1\,\mathrm{V\,s}$. For a non-uniform field $\Phi_m = \int\vec{B} \cdot \mathrm{d}\vec{S}$; the magnetic flux through any closed surface is zero, because the field lines are closed.

### Discover the pattern: when is a voltage induced?

We connect a sensitive voltmeter to a coil and try several things:

| Experiment | Voltmeter |
|---|---|
| The magnet is at rest outside or inside the coil | $0$ |
| We push the magnet into the coil | deflection |
| We pull the magnet out | deflection in the opposite direction |
| We push the magnet in faster | larger deflection |
| We rotate the coil next to a magnet at rest | deflection |
| We switch the current in a neighbouring coil on or off | brief deflection |

:::premisli
What do all the experiments in which the voltmeter deflects have in common? Why does a large magnet at rest give nothing?
---
In all of them the magnetic flux through the coil **changes** with time: because of a change in field, position or angle. A magnet at rest gives a constant flux, so there is no voltage, no matter how strong the magnet is. A faster change gives a larger voltage, and a reversed change gives the opposite one.
:::

**8. Faraday's law of induction.** We write the pattern from the table as a law. Let the magnetic flux through the surface enclosed by a closed loop change with time. Then a **voltage is induced** in the loop:

$$U_i = -N\,\frac{\mathrm{d}\Phi_m}{\mathrm{d}t}$$

for a coil of $N$ turns, each of which encloses the same flux. We can change the flux by changing the field, the area or the angle. **Lenz's law** (the minus sign in the equation) gives the direction: the induced current flows so that its magnetic field opposes the change in flux that produced it. This is a consequence of conservation of energy: if the induced current reinforced the change, it would grow by itself without any work being done.

**9. A moving conductor.** A rod of length $l$ moving with velocity $v$ perpendicular to a field $B$, and itself perpendicular to the field, has an induced voltage between its ends of

$$U_i = Blv.$$

*Derivation:* an electron in the rod experiences a force $e_0vB$ along the rod. The electrons move until the electric field of the charges at the ends balances the magnetic force, $e_0E = e_0vB$, so $U = El = Blv$. Faraday's law gives the same: the area of the loop closed by the rod increases at the rate $\mathrm{d}S/\mathrm{d}t = lv$, so $\mathrm{d}\Phi_m/\mathrm{d}t = Blv$.

**10. Generator and transformer.** A coil with $N$ turns and area $S$ rotating with angular velocity $\omega$ in a uniform field has flux $BS\cos\omega t$; its time derivative is $-BS\omega\sin\omega t$, so an alternating voltage $U_i = NBS\omega\sin\omega t$ is induced in it. In an **ideal transformer** (all the flux stays in the iron core and there are no losses) the two coils enclose the same flux, so the same voltage $-\mathrm{d}\Phi_m/\mathrm{d}t$ is induced in each turn, and the ratio of the voltages equals the ratio of the numbers of turns: $U_2/U_1 = N_2/N_1$.

**11. Self-induction.** The current through a coil creates a flux through its own turns; the total flux through all the turns is proportional to the current, $N\Phi_m = LI$, where $L$ is the **inductance** (unit henry, $1\,\mathrm{H} = 1\,\mathrm{V\,s/A}$). When the current changes, a voltage $U_i = -L\,\mathrm{d}I/\mathrm{d}t$ is induced. For a long solenoid $L = \mu_0N^2S/l$, and the stored energy is $W = \tfrac{1}{2}LI^2$. *Derivation:* with $B = \mu_0NI/l$ we have $N\Phi_m = NBS = \mu_0N^2SI/l$. As the current grows, the source does work against the induced voltage with power $P = LI\,\mathrm{d}I/\mathrm{d}t$; integration from $0$ to $I$ gives $W = \tfrac{1}{2}LI^2$.

## Rešeni primeri

### Example 1 (easier)

A current of $10\,\mathrm{A}$ flows through a long straight conductor. What is the magnetic flux density at a distance of $2.0\,\mathrm{cm}$ from the conductor? Parallel to it, at this distance, we stretch a second conductor carrying a current of $5.0\,\mathrm{A}$ in the same direction. What force does the first conductor exert on $1.0\,\mathrm{m}$ of the second conductor, and in which direction?

**Podatki:** $I_1 = 10\,\mathrm{A}$, $r = 2.0\,\mathrm{cm} = 0.020\,\mathrm{m}$, $I_2 = 5.0\,\mathrm{A}$ (same direction), $l = 1.0\,\mathrm{m}$, $\mu_0 = 4\pi \cdot 10^{-7}\,\mathrm{V\,s/(A\,m)}$
**Iščemo:** the flux density $B$ and the force $F$ on the second conductor

:::formula
$B = \dfrac{\mu_0I_1}{2\pi r}$, $F = I_2lB$
:::

**Rešitev:**

1. The conductor is long and straight, so $B = \mu_0I_1/(2\pi r)$ from Ampère's law holds: $B = 4\pi \cdot 10^{-7} \cdot 10/(2\pi \cdot 0.020)\,\mathrm{T} = 2 \cdot 10^{-7} \cdot 10/0.020\,\mathrm{T} = 1.0 \cdot 10^{-4}\,\mathrm{T}$.
2. This is $100\,\mu\mathrm{T}$, twice the Earth's field; that is why current-carrying conductors disturb a compass.
3. The field is perpendicular to the second conductor, so $F = I_2lB = 5.0 \cdot 1.0 \cdot 1.0 \cdot 10^{-4}\,\mathrm{N} = 5.0 \cdot 10^{-4}\,\mathrm{N}$.
4. Answer: the field at a distance of $2.0\,\mathrm{cm}$ is $1.0 \cdot 10^{-4}\,\mathrm{T}$; the conductors attract each other because the currents flow in the same direction, and the force per metre of the second conductor is $0.50\,\mathrm{mN}$.

### Example 2

In a mass spectrometer we accelerate singly positively charged carbon ions from rest through a voltage of $2000\,\mathrm{V}$; they then enter a uniform magnetic field of $0.20\,\mathrm{T}$ perpendicularly, trace a semicircle and hit a detector. What is the speed of the ion $\mathrm{^{12}C^+}$, what are the radii of the paths for $\mathrm{^{12}C^+}$ and $\mathrm{^{13}C^+}$, and how far apart do they hit the detector? The atomic mass unit is $1.66 \cdot 10^{-27}\,\mathrm{kg}$; we neglect the mass of the electron.

**Podatki:** $q = +e_0 = 1.602 \cdot 10^{-19}\,\mathrm{C}$, $U = 2000\,\mathrm{V}$, $B = 0.20\,\mathrm{T}$, $m_{12} = 12\,\mathrm{u}$, $m_{13} = 13\,\mathrm{u}$, $1\,\mathrm{u} = 1.66 \cdot 10^{-27}\,\mathrm{kg}$, the ions enter perpendicular to the field
**Iščemo:** the speed $v_{12}$, the radii $r_{12}$ and $r_{13}$, the distance between the points of impact $\Delta x$

:::formula
$e_0U = \tfrac{1}{2}mv^2$, $r = \dfrac{mv}{e_0B} = \dfrac{1}{B}\sqrt{\dfrac{2mU}{e_0}}$, $\Delta x = 2(r_{13} - r_{12})$
:::

**Rešitev:**

1. $m_{12} = 12 \cdot 1.66 \cdot 10^{-27}\,\mathrm{kg} = 1.992 \cdot 10^{-26}\,\mathrm{kg}$.
2. The work of the electric field $e_0U$ is converted into kinetic energy, so $v_{12} = \sqrt{2e_0U/m_{12}} = \sqrt{2 \cdot 1.602 \cdot 10^{-19} \cdot 2000/1.992 \cdot 10^{-26}}\,\mathrm{m/s} \approx 1.794 \cdot 10^5\,\mathrm{m/s}$.
3. The Lorentz force plays the role of the centripetal force: $r_{12} = m_{12}v_{12}/(e_0B) = 1.992 \cdot 10^{-26} \cdot 1.794 \cdot 10^5/(1.602 \cdot 10^{-19} \cdot 0.20)\,\mathrm{m} \approx 0.1115\,\mathrm{m}$ (more precisely $0.11151\,\mathrm{m}$).
4. Since $r \propto \sqrt{m}$: $r_{13} = r_{12}\sqrt{13/12} \approx 0.11606\,\mathrm{m}$.
5. The ions hit the detector after half a circle, that is, one diameter away from the entrance: $\Delta x = 2(0.11606 - 0.11151)\,\mathrm{m} \approx 9.1\,\mathrm{mm}$.
6. Answer: the ion $\mathrm{^{12}C^+}$ has a speed of about $1.8 \cdot 10^5\,\mathrm{m/s}$ and moves in a circle of radius $11.2\,\mathrm{cm}$, and the ion $\mathrm{^{13}C^+}$ in one of radius $11.6\,\mathrm{cm}$; the isotopes hit the detector approximately $9\,\mathrm{mm}$ apart.

### Example 3 (harder)

A metal rod of length $0.50\,\mathrm{m}$ slides without friction along two parallel horizontal rails that are connected at one end by a resistor of $0.80\,\Omega$. The system is in a vertical uniform magnetic field of $0.40\,\mathrm{T}$. We pull the rod, whose mass is $0.10\,\mathrm{kg}$, at a constant speed of $2.0\,\mathrm{m/s}$. What is the induced voltage, what current flows, with what force must we pull the rod and what is the pulling power? Then we let go of the rod. How much further does it travel, and how much heat is released in the resistor in the process? We neglect the resistance of the rod and rails.

**Podatki:** $l = 0.50\,\mathrm{m}$, $R = 0.80\,\Omega$, $B = 0.40\,\mathrm{T}$ (perpendicular to the plane of the rails), $v = 2.0\,\mathrm{m/s}$ (constant), $m = 0.10\,\mathrm{kg}$, no friction, resistance of the rod and rails negligible
**Iščemo:** $U_i$, $I$, the pulling force $F$, the power $P$; the distance $x$ after release, the heat $Q$

:::formula
$U_i = Blv$, $I = U_i/R$, $F = IlB = \dfrac{B^2l^2v}{R}$, $P = Fv = I^2R$; $m\dfrac{\mathrm{d}v}{\mathrm{d}t} = -\dfrac{B^2l^2v}{R}$
:::

**Rešitev:**

1. The rod, the velocity and the field are mutually perpendicular, so $U_i = Blv$ holds: $U_i = 0.40\,\mathrm{T} \cdot 0.50\,\mathrm{m} \cdot 2.0\,\mathrm{m/s} = 0.40\,\mathrm{V}$.
2. Current: $I = 0.40\,\mathrm{V}/0.80\,\Omega = 0.50\,\mathrm{A}$.
3. The current-carrying rod experiences a magnetic force $F_m = IlB = 0.50 \cdot 0.50 \cdot 0.40\,\mathrm{N} = 0.10\,\mathrm{N}$. By Lenz's law it opposes the motion (it brakes the rod).
4. For a constant speed the pulling force must have the same magnitude: $F = 0.10\,\mathrm{N}$.
5. Pulling power: $P = Fv = 0.10\,\mathrm{N} \cdot 2.0\,\mathrm{m/s} = 0.20\,\mathrm{W}$. Check: $I^2R = 0.25 \cdot 0.80\,\mathrm{W} = 0.20\,\mathrm{W}$ ✓.
6. After release the only horizontal force is the braking magnetic force; from steps 1 to 3, for an arbitrary speed $F_m = B^2l^2v/R$, so $m\,\mathrm{d}v/\mathrm{d}t = -B^2l^2v/R$.
7. We are interested in the distance, so we write $\mathrm{d}v/\mathrm{d}t = v\,\mathrm{d}v/\mathrm{d}x$ and cancel $v$: $m\,\mathrm{d}v = -(B^2l^2/R)\,\mathrm{d}x$. The speed therefore decreases linearly with distance.
8. Until the rod stops: $x = \dfrac{mvR}{B^2l^2} = \dfrac{0.10 \cdot 2.0 \cdot 0.80}{0.40^2 \cdot 0.50^2}\,\mathrm{m} = 4.0\,\mathrm{m}$. (In time, the speed decreases exponentially with the time constant $mR/(B^2l^2) = 2.0\,\mathrm{s}$, but the distance is finite.)
9. All the kinetic energy is converted into heat in the resistor: $Q = \tfrac{1}{2}mv^2 = 0.5 \cdot 0.10 \cdot 2.0^2\,\mathrm{J} = 0.20\,\mathrm{J}$.
10. Answer: a voltage of $0.40\,\mathrm{V}$ is induced, a current of $0.50\,\mathrm{A}$ flows, and we pull the rod with a force of $0.10\,\mathrm{N}$ and a power of $0.20\,\mathrm{W}$, which is entirely converted into heat in the resistor. After release the rod travels another $4.0\,\mathrm{m}$, and $0.20\,\mathrm{J}$ of heat is released in the resistor.

### Example 4: your turn

In a workshop we wind a coil of $800$ turns over a length of $10\,\mathrm{cm}$ on a plastic tube; the cross-section of the coil is $2.0\,\mathrm{cm^2}$. A current of $0.50\,\mathrm{A}$ flows through it. A switch interrupts the current in $2.0\,\mathrm{ms}$. What is the field in the coil, what is the flux through one turn, and what average voltage is induced in the coil on switching off?

**Podatki:** $N = 800$, $l = 10\,\mathrm{cm} = 0.10\,\mathrm{m}$, $S = 2.0\,\mathrm{cm^2} = 2.0 \cdot 10^{-4}\,\mathrm{m^2}$, $I = 0.50\,\mathrm{A}$, $\Delta t = 2.0\,\mathrm{ms}$, the core is plastic, $\mu_0 = 4\pi \cdot 10^{-7}\,\mathrm{V\,s/(A\,m)}$
**Iščemo:** the flux density $B$, the flux $\Phi_m$ through one turn, the average induced voltage $|U_i|$

:::formula
$B = \dfrac{\mu_0NI}{l}$, $\Phi_m = BS$, $|U_i| = N\dfrac{\Delta\Phi_m}{\Delta t}$
:::

**Rešitev:**

1. The coil is much longer than its diameter, so the field inside is uniform: $B = 4\pi \cdot 10^{-7} \cdot 800 \cdot 0.50/0.10\,\mathrm{T} \approx 5.03 \cdot 10^{-3}\,\mathrm{T}$.
2. The field is parallel to the axis, and so to the normal of each turn ($\cos\theta = 1$): $\Phi_m = 5.03 \cdot 10^{-3} \cdot 2.0 \cdot 10^{-4}\,\mathrm{Wb} \approx 1.01 \cdot 10^{-6}\,\mathrm{Wb}$.
3. On switching off, the flux falls to zero. Determine the voltage and its direction yourself, then check:

:::premisli
What is the average induced voltage? In which direction does the induced current flow relative to the original current?
---
$|U_i| = 800 \cdot 1.01 \cdot 10^{-6}\,\mathrm{Wb}/(2.0 \cdot 10^{-3}\,\mathrm{s}) \approx 0.40\,\mathrm{V}$. By Lenz's law the induced current opposes the decrease in flux, so it flows in the same direction as the original current and tries to maintain it. $L\,\Delta I/\Delta t$ with $L = \mu_0N^2S/l$ gives the same result.
:::

## Pogoste napake

- **The Lorentz force in the direction of the field.** The force is perpendicular to $\vec{B}$ and to $\vec{v}$, not parallel to the field. For motion along the field lines the force is zero.
- **The magnetic force does work.** The Lorentz force is perpendicular to the velocity, so it does not change the kinetic energy of the particle. Ions are accelerated by the electric field; the magnetic field only bends their paths.
- **The field of a conductor falling as $1/r^2$.** The field of a long straight conductor falls off as $1/r$, not as $1/r^2$.
- **A voltage is induced because of the field.** A voltage is caused by a **change** in flux, not by the flux itself.
- **Forgotten number of turns.** For a coil, multiply the change in flux through one turn by $N$.

## Povzetek

- Lorentz force $\vec{F} = q\vec{v} \times \vec{B}$; circular motion: $r = mv/(|q|B)$, $\omega = |q|B/m$; force on a conductor $\vec{F} = I\vec{l} \times \vec{B}$.
- Ampère's law $\oint\vec{B} \cdot \mathrm{d}\vec{s} = \mu_0I$; straight conductor $B = \mu_0I/(2\pi r)$; long solenoid $B = \mu_0NI/l$.
- Magnetic flux $\Phi_m = BS\cos\theta$.
- Faraday's law $U_i = -N\,\mathrm{d}\Phi_m/\mathrm{d}t$; Lenz's law: the induced current opposes the change; moving rod $U_i = Blv$.
- Generator $U_i = NBS\omega\sin\omega t$; transformer $U_2/U_1 = N_2/N_1$; self-induction $U_i = -L\,\mathrm{d}I/\mathrm{d}t$.

## Za izpit

You must be able to state:

- the Lorentz force, the proof that it does no work, and the derivation of $r = mv/(|q|B)$ and $\omega = |q|B/m$ with their conditions;
- the force on a current-carrying conductor and its derivation from the Lorentz force;
- Ampère's law with its condition (steady currents) and the derivation of the field of a long straight conductor and of a long solenoid;
- the definition of magnetic flux, Faraday's law and Lenz's law, justified by conservation of energy;
- the derivation of $U_i = Blv$ in two ways and the derivation of $L = \mu_0N^2S/l$ and $W = \tfrac{1}{2}LI^2$.

### Problem 1

Two parallel rails with a separation of $0.40\,\mathrm{m}$ are inclined at $30^\circ$ to the horizontal and connected at the lower end by a resistor of $0.50\,\Omega$. The system is in a **vertical** uniform field of $0.60\,\mathrm{T}$. A horizontal rod of mass $50\,\mathrm{g}$, perpendicular to the rails, slides along them from rest without friction. Neglect the resistance of the rod and rails, $g = 9.81\,\mathrm{m/s^2}$. Derive an expression for the terminal velocity of the rod and calculate it. What is the current at this velocity? Show that the power of the weight equals the thermal power in the resistor.

**Rešitev:**

1. The normal to the plane of the rails makes an angle $\alpha$ with the vertical field, so the flux through the loop is $BS\cos\alpha$. A rod moving with speed $v$ along the rails changes the area of the loop at the rate $lv$, so $|U_i| = Blv\cos\alpha$ and $I = Blv\cos\alpha/R$.
2. The rod is horizontal and the field vertical, so the force $I\vec{l} \times \vec{B}$ is horizontal, has magnitude $IlB$ and is perpendicular to the rod. By Lenz's law it opposes the motion; its component along the slope is $IlB\cos\alpha$.
3. Newton's second law along the slope: $ma = mg\sin\alpha - \dfrac{B^2l^2v\cos^2\alpha}{R}$. The braking force grows with speed, so the acceleration falls towards zero.
4. Terminal velocity ($a = 0$): $v_k = \dfrac{mgR\sin\alpha}{B^2l^2\cos^2\alpha} = \dfrac{0.050 \cdot 9.81 \cdot 0.50 \cdot 0.50}{0.60^2 \cdot 0.40^2 \cdot 0.75}\,\mathrm{m/s} \approx 2.84\,\mathrm{m/s}$.
5. Current: $I = \dfrac{0.60 \cdot 0.40 \cdot 2.84 \cdot 0.866}{0.50}\,\mathrm{A} \approx 1.18\,\mathrm{A}$.
6. Power of the weight: $mg\sin\alpha \cdot v_k = 0.050 \cdot 9.81 \cdot 0.50 \cdot 2.839\,\mathrm{W} \approx 0.696\,\mathrm{W}$; thermal power $I^2R = 1.18^2 \cdot 0.50\,\mathrm{W} \approx 0.696\,\mathrm{W}$. In general: for $a = 0$ we have $mg\sin\alpha = B^2l^2v_k\cos^2\alpha/R$, and multiplying by $v_k$ gives $mg\sin\alpha\,v_k = (Blv_k\cos\alpha)^2/R = I^2R$.
7. Answer: $v_k = mgR\sin\alpha/(B^2l^2\cos^2\alpha) \approx 2.84\,\mathrm{m/s}$, the current is about $1.18\,\mathrm{A}$; at the terminal velocity all the potential energy released is converted into heat in the resistor.

### Problem 2

State Ampère's law precisely, with all its conditions, and use it to derive the flux density of a long straight conductor and of a long solenoid. Justify whether you can use Ampère's law to calculate the field at the centre of a circular loop.

**Rešitev:**

1. Let the currents be steady. Then for every closed path $\oint\vec{B} \cdot \mathrm{d}\vec{s} = \mu_0I$, where $I$ is the total current through the surface enclosed by the path (currents that do not pass through it do not count).
2. Straight conductor: because of axial symmetry $B$ depends only on $r$ and is tangential to circles around the conductor. For a path along a circle of radius $r$ the integral is $B \cdot 2\pi r = \mu_0I$, so $B = \mu_0I/(2\pi r)$.
3. Solenoid: inside, the field is uniform and parallel to the axis; outside it is negligible. A rectangular path with inner side $x$ gives the integral $Bx$; the outer side contributes zero, and so do the sides perpendicular to the axis ($\vec{B} \perp \mathrm{d}\vec{s}$).
4. The path encloses $Nx/l$ turns, that is, a current $NIx/l$; from $Bx = \mu_0NIx/l$ it follows that $B = \mu_0NI/l$.
5. Circular loop: the law does hold, but there is no path on which $B$ would by symmetry be constant and everywhere parallel or perpendicular to the path, so we cannot express the integral in terms of $B$ at the centre.
6. Answer: we cannot calculate the field at the centre of the loop with Ampère's law; we use the Biot-Savart law, which gives $B = \mu_0I/(2R)$.

## Drugače: Na sliki

The rod on the rails from Example 3 (the field points out of the page, $\odot$):

:::risba skica
opis: A view from above of two parallel horizontal rails connected at the left end by a resistor R. Across them lies a rod, drawn vertically, of length l = 0.50 m, moving to the right with speed v = 2.0 m/s. The magnetic field B = 0.40 T points out of the page (symbols ⊙). The induced current I flows down the rod, to the left along the lower rail and up through the resistor, that is, clockwise. The magnetic force on the rod points to the left, against the motion.
območje: 0; -0,8 .. 12,5; 6,4
črta: 1; 1 -> 11; 1
črta: 1; 5 -> 11; 5
črta: 1; 1 -> 1; 2,4
črta: 1; 3,6 -> 1; 5
pravokotnik: 0,7; 2,4 .. 1,3; 3,6
napis: 1,5; 3 | R = 0,80 Ω | desno
napis: 3,8; 4,2 | ⊙ | sredina | siva
napis: 5; 4,2 | ⊙ | sredina | siva
napis: 3,8; 1,8 | ⊙ | sredina | siva
napis: 5; 1,8 | ⊙ | sredina | siva
napis: 8,6; 4,2 | ⊙ | sredina | siva
napis: 10; 4,2 | ⊙ | sredina | siva
napis: 8,6; 1,8 | ⊙ | sredina | siva
napis: 10; 1,8 | ⊙ | sredina | siva
napis: 9,6; 0,4 | B = 0.40 T (out of the page) | pod | siva
črta: 7; 0,7 -> 7; 5,3 | debelo
napis: 7; 5,4 | rod, l = 0.50 m | nad
puščica: 7; 3 -> 8,5; 3 | | | zelena
napis: 8,7; 3 | v = 2,0 m/s | desno | zelena
puščica: 7; 3 -> 5,6; 3 | | | rdeča
napis: 6,3; 2,8 | F_m | pod | rdeča
puščica: 5; 1 -> 3; 1 | I | pod | oranžna
puščica: 3; 5 -> 5; 5 | I | nad | oranžna
:::

The rod slides to the right and the flux increases; the induced current creates a field into the page, and the magnetic force on the rod points to the left, against the motion.

## Drugače: Uporaba v stroki

**NMR and MRI.** Protons in a field $B$ precess with frequency $\nu = \gamma B/(2\pi)$, where $\gamma/(2\pi) \approx 42.6\,\mathrm{MHz/T}$; in a field of $1.5\,\mathrm{T}$ this is about $64\,\mathrm{MHz}$. The precession of the excited nuclei induces a voltage in the receiver coil, which we measure. The chemical shift arises because the electrons around a nucleus slightly weaken the field that the nucleus experiences.

**The electromagnetic flow meter.** A conducting liquid (water, blood, acids) flows through a pipe in a field $B$; the Lorentz force separates the ions, so a voltage $U = Bdv$ appears between electrodes on the wall ($d$ is the internal diameter of the pipe, $v$ the average flow velocity); from it we obtain the flow rate without any parts that would obstruct the flow.

**Induction heating.** The alternating field of a coil induces eddy currents in a metal, which heat it: in industry this is used to melt and harden metals, and in the laboratory to heat crucibles.

**Energy transmission.** Transformers raise the voltage to several hundred kilovolts so that the current and the losses $I^2R$ in the transmission line are small.

## Drugače: Bolj natančno

**The Biot-Savart law.** In general we calculate the field of a current from

$$\mathrm{d}\vec{B} = \frac{\mu_0I}{4\pi}\,\frac{\mathrm{d}\vec{l} \times \hat{r}}{r^2}.$$

For the centre of a circular loop all the contributions are parallel and $r = R$, so $B = \frac{\mu_0I}{4\pi R^2} \cdot 2\pi R = \frac{\mu_0I}{2R}$. Ampère's law is the integral form of the same laws for steady currents.

**The rotational electric field.** For a loop at rest in a changing field the Lorentz force does not explain the voltage; there the changing magnetic field creates a rotational electric field, $\oint\vec{E} \cdot \mathrm{d}\vec{s} = -\mathrm{d}\Phi_m/\mathrm{d}t$. This is one of Maxwell's equations.

## Preveri se

? An electron moves parallel to the field lines of a uniform magnetic field. What magnetic force acts on it?
+ Zero.
- The greatest possible, $e_0vB$.
~ You have swapped parallel and perpendicular: the force is greatest for motion perpendicular to the field lines, when $\sin\theta = 1$.
- Half of the greatest, $e_0vB/2$.
~ You would get half at an angle of $30^\circ$; for motion along the field lines $\sin 0^\circ = 0$.
> $F = |q|vB\sin\theta$, and for $\theta = 0$ we have $\sin\theta = 0$.

? The flux density at a distance $r$ from a long straight conductor is $B$. What is it at a distance $2r$?
- $B/4$
~ You used the $1/r^2$ fall-off that holds for a point charge; the field of a long straight conductor falls off as $1/r$.
+ $B/2$
- $2B$
~ The field does not increase with distance: further from the conductor the field lines are sparser, because the same $\mu_0I$ from Ampère's law is spread over a longer circle.
> $B = \mu_0I/(2\pi r)$ falls off as $1/r$.

? A long solenoid has $500$ turns over a length of $25\,\mathrm{cm}$ and carries a current of $2.0\,\mathrm{A}$. What is the flux density inside?
- $0.50\,\mathrm{mT}$
~ The result is too small by a factor of $10$: you made a mistake in the power of ten; check $\mu_0 = 4\pi \cdot 10^{-7}\,\mathrm{V\,s/(A\,m)}$.
+ $5.0\,\mathrm{mT}$
- $2.5\,\mathrm{mT}$
~ You mixed in the factor $\tfrac{1}{2}$ from the formula for a circular loop $\mu_0I/(2R)$; it does not appear in $B = \mu_0NI/l$.
> $B = \mu_0NI/l = 4\pi \cdot 10^{-7} \cdot 500 \cdot 2.0/0.25\,\mathrm{T} \approx 5.0 \cdot 10^{-3}\,\mathrm{T}$.

? A transformer has $1000$ turns and a voltage of $230\,\mathrm{V}$ on the primary side, and $50$ turns on the secondary side. What is the secondary voltage?
- $4600\,\mathrm{V}$
~ You inverted the ratio: a secondary with fewer turns lowers the voltage, it does not raise it.
+ $11.5\,\mathrm{V}$
- $230\,\mathrm{V}$
~ A transformer does not pass the voltage on unchanged: the same voltage is induced in each turn, so the total is proportional to the number of turns.
> $U_2 = U_1N_2/N_1 = 230 \cdot 50/1000\,\mathrm{V} = 11.5\,\mathrm{V}$.

? For the rod on the rails (Example 3) a classmate writes: “The induced current creates a magnetic force in the direction of motion, so once we give the rod a push, it moves by itself and heats the resistor.” Where is the mistake?
- The mistake is only in the magnitude of the force; the direction is correct.
~ The direction is precisely the essence of the mistake: a force in the direction of motion would accelerate the rod without any work being done.
+ By Lenz's law the force opposes the motion; without pulling, the rod stops.
- There is no mistake, since the magnetic force does no work.
~ The Lorentz force on an individual charge indeed does no work, but the force $IlB$ on the rod brakes it and converts its kinetic energy into heat.
> A force in the direction of motion would accelerate the rod and heat the resistor without any work being done, which violates conservation of energy.

:::simboli
\vec{F} | magnetic (Lorentz) force | \vec{F} = q\,\vec{v} \times \vec{B} | N | perpendicular to the velocity and to the field
F | magnitude of the magnetic force | F = \lvert q\rvert vB\sin\theta | N | on a conductor: F = IlB sin θ
q | charge of the particle | | C
\vec{v} | velocity vector of the particle | | m/s
v | speed of the particle | | m/s | for a sliding conductor, the speed of the conductor
\vec{B} | magnetic flux density vector | | T
B | magnetic flux density | | T
\theta | angle between the velocity (current) and the field | | ° | for flux, the angle between the field and the normal
r | radius of the particle's path or distance from the conductor | | m | radius of the path of a charge: r = mv/(qB) for q > 0
r_{12}, r_{13} | radii of the paths of the carbon-12 and carbon-13 ions | | m
m | mass of the particle | | kg
\omega | angular velocity of the particle's circular motion | \omega = \frac{\lvert q\rvert B}{m} | s^{-1} | for a generator, the angular velocity of the coil
I | electric current | | A
I_1, I_2 | currents in parallel conductors 1 and 2 | | A
\vec{l} | length vector of the conductor (in the direction of the current) | | m
l | length of the conductor or coil | | m
\vec{s} | element of the path around the current | | m | in Ampère's law
\mu_0 | magnetic constant (permeability of free space) | | V\,s/(A\,m) | 4π · 10⁻⁷ V s/(A m)
N | number of turns of the coil | | –
\Phi_m | magnetic flux | \Phi_m = BS\cos\theta | Wb | 1 Wb = 1 T m²
\vec{S} | surface vector (perpendicular to the surface) | | m^2 | its magnitude is the area of the surface
S | area of the surface (turn) | | m^2
U_i | induced voltage | U_i = -N\,\frac{\mathrm{d}\Phi_m}{\mathrm{d}t} | V | moving conductor: U_i = Blv
\Delta\Phi_m | change in magnetic flux | | Wb | in a time Δt; average induced voltage N ΔΦ_m/Δt
t | time | | s
e_0 | elementary charge | | C | 1{,}602 · 10⁻¹⁹ C
U | accelerating voltage | | V
\Delta x | distance between the points of impact of the ions | \Delta x = 2(r_{13} - r_{12}) | m
R | electrical resistance of the circuit | | Ω | for a circular loop, its radius
P | power | P = Fv = I^2R | W
\hat{r} | unit vector from the conductor element to the point | | –
x | distance travelled by the rod until it stops; for a solenoid, the length of the inner side of the path | x = \frac{mvR}{B^2l^2} | m
Q | heat in the resistor | | J
v_k | terminal velocity of the rod on the slope | | m/s
\alpha | inclination of the rails | | °
g | acceleration due to gravity | | m/s^2 | 9{,}81 m/s²
a | acceleration of the rod | | m/s^2
L | inductance | N\Phi_m = LI | H
W | energy of the coil's magnetic field | W = \tfrac{1}{2}LI^2 | J
n | number of charge carriers per unit volume | | m^{-3}
v_d | average (drift) velocity of the charge carriers | | m/s
:::
