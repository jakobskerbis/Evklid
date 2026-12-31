---
izvirnik: ad5227f93a4b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Christian Doppler proposed that the motion of a star changes the colour of its light. The idea was soon tested with sound: musicians on an open railway wagon played a steady note, and listeners with a good ear beside the track heard that the note was higher as the train approached and lower as it moved away. Even before that, Newton had calculated the speed of sound in air and obtained a value approximately $15\,\%$ too small; the error was later corrected by Laplace, who took into account that air in a sound wave is compressed adiabatically. The same mathematical description holds for sound, a wave on a string, a seismic pulse and light. Today you meet it in an ultrasound scan, in every musical instrument and in the radar that measures the speed of a car before the driver pays a fine.

## Razlaga

### What travels when a wave travels?

It is tempting to imagine that a wave carries matter along with it: that sound “flows” from the loudspeaker to the ear like a puff of air. Paint a small piece of a rope and send a wave along it: the piece jumps up and down and returns to its place. What travels is a **disturbance**, and energy with it, while the matter only oscillates about its position. A wave is therefore a way for energy to spread through space without matter moving from one place to another.

**1. Types of waves.** In a **transverse** wave the particles oscillate perpendicular to the direction of propagation (a wave on a rope; in light it is the electric and magnetic fields that oscillate in this way). In a **longitudinal** wave they oscillate along the direction of propagation (sound in gases and liquids, where compressions and rarefactions alternate). Both types can propagate in solids, at different speeds.

### Description and speed

**2. Sinusoidal waves.** The displacement of the particles in a wave propagating in the $+x$ direction is

$$s(x, t) = s_0\sin(kx - \omega t).$$

Here $s_0$ is the amplitude, $\omega = 2\pi\nu$ the angular frequency, $k = 2\pi/\lambda$ the **wavenumber** and $\lambda$ the **wavelength**. A point of constant phase (e.g. the crest of a wave) moves with the **wave speed** (phase velocity): from $kx - \omega t = \text{const.}$ it follows that $k\,\mathrm{d}x = \omega\,\mathrm{d}t$, so

$$c = \frac{\mathrm{d}x}{\mathrm{d}t} = \frac{\omega}{k} = \lambda\nu.$$

A wave in the $-x$ direction is written with $\sin(kx + \omega t)$. Note: $c$ is the speed at which the disturbance propagates; the velocity of a particle $\partial s/\partial t$ is something else and has amplitude $\omega s_0$.

**3. The wave equation.** Let a string be uniform with linear density $\mu = m/l$ and stretched with a force $F$, and let the displacements be small ($|\partial s/\partial x| \ll 1$, so the tension in the string does not change); we neglect weight and damping. Then the transverse displacement satisfies

$$\frac{\partial^2 s}{\partial t^2} = c^2\,\frac{\partial^2 s}{\partial x^2}, \qquad c = \sqrt{\frac{F}{\mu}}.$$

*Derivation:* the piece between $x$ and $x + \mathrm{d}x$ of mass $\mu\,\mathrm{d}x$ experiences a transverse force $F\left[\frac{\partial s}{\partial x}(x + \mathrm{d}x) - \frac{\partial s}{\partial x}(x)\right] = F\frac{\partial^2 s}{\partial x^2}\mathrm{d}x$, and Newton's second law gives $\mu\,\mathrm{d}x\,\frac{\partial^2 s}{\partial t^2} = F\frac{\partial^2 s}{\partial x^2}\mathrm{d}x$.

This is the **wave equation**. Every twice differentiable function of the form $s = f(x - ct) + g(x + ct)$ is a solution; for $s = f(x - ct)$ we have $\partial^2 s/\partial t^2 = c^2f''$ and $\partial^2 s/\partial x^2 = f''$. A disturbance of any shape therefore travels unchanged in both directions. For sound in a gas the same equation holds for the pressure or the displacement, and the speed is

$$c = \sqrt{\frac{\kappa RT}{M}},$$

where $\kappa = c_p/c_V$ is the ratio of the specific heat capacities (for air $1.4$), $T$ the absolute temperature and $M$ the molar mass. *Derivation (Laplace):* in a medium $c = \sqrt{K/\rho}$ with bulk modulus $K = -V\,\mathrm{d}p/\mathrm{d}V$. The compressions in a sound wave are fast and therefore adiabatic: from $pV^\kappa = \text{const.}$ we get $\mathrm{d}p/\mathrm{d}V = -\kappa p/V$ and $K = \kappa p$. For an ideal gas $\rho = pM/(RT)$, so $c = \sqrt{\kappa p/\rho} = \sqrt{\kappa RT/M}$. The same formula $c = \sqrt{K/\rho}$ holds in a liquid; in water the speed of sound is about $1500\,\mathrm{m/s}$, and in air at $20\,^\circ\mathrm{C}$ about $343\,\mathrm{m/s}$.

:::premisli
If we shake a rope faster (at a higher frequency), does the wave run along it faster?
---
No. The speed is determined only by the tension in the rope and its linear density, $c = \sqrt{F/\mu}$. At the same speed a higher frequency gives a shorter wavelength, $\lambda = c/\nu$.
:::

### Energy and sound

**4. Energy and intensity.** A wave transfers energy. The **energy flux density** (intensity) $j$ is the power that flows through a unit area perpendicular to the direction of propagation, $j = P/S$, unit $\mathrm{W/m^2}$. For a sinusoidal wave $j \propto s_0^2\omega^2$; for sound in a medium of density $\rho$, $j = \tfrac12\rho c\,\omega^2s_0^2$. Let a point source of power $P$ radiate uniformly in all directions and let the medium not absorb energy. Then in the steady state the whole power $P$ flows through every sphere of radius $r$, so at a distance $r$

$$j = \frac{P}{4\pi r^2}.$$

**5. Sound and decibels.** The ear detects intensities from approximately $j_0 = 10^{-12}\,\mathrm{W/m^2}$ (the threshold of hearing at $1\,\mathrm{kHz}$) to approximately $1\,\mathrm{W/m^2}$ (the threshold of pain). Since the range is so large, we use the logarithmic **sound intensity level**

$$L = 10\,\mathrm{dB} \cdot \log_{10}\frac{j}{j_0}.$$

Ten times the intensity means $10\,\mathrm{dB}$ more, and twice the intensity about $3\,\mathrm{dB}$ more. We hear frequencies from about $20\,\mathrm{Hz}$ to $20\,\mathrm{kHz}$; above that is **ultrasound**, below that **infrasound**.

### Standing waves

**6. Superposition and reflection.** Since the wave equation is linear, the displacements of two waves add. At a rigidly fixed end of a string a wave is reflected with inverted phase (the displacement there must be zero), and at a free end without a change of phase. If two waves with similar frequencies $\nu_1$ and $\nu_2$ are added, the loudness oscillates with frequency $|\nu_1 - \nu_2|$; this is called **beats**.

**7. Standing waves.** Let us add two identical waves travelling in opposite directions (using $\sin a + \sin b = 2\sin\frac{a+b}{2}\cos\frac{a-b}{2}$):

$$s = s_0\sin(kx - \omega t) + s_0\sin(kx + \omega t) = 2s_0\sin(kx)\cos(\omega t).$$

This is no longer a travelling wave: each particle oscillates with amplitude $2s_0|\sin kx|$. At the **nodes** ($\sin kx = 0$, every half wavelength) the particles are at rest, while at the **antinodes** they oscillate with the greatest amplitude. The distance between neighbouring nodes is $\lambda/2$.

**8. Normal modes.** Let a string of length $l$ be fixed at both ends: $s(0, t) = s(l, t) = 0$ for every $t$. The standing wave $2s_0\sin(kx)\cos(\omega t)$ satisfies the first condition automatically, while the second requires $\sin kl = 0$, so $kl = n\pi$. A whole number of half wavelengths fits into the length, $l = n\lambda_n/2$, so the **natural frequencies** are

$$\nu_n = n\,\frac{c}{2l}, \qquad n = 1, 2, 3, \dots$$

The frequency $\nu_1$ is the **fundamental**, and the higher ones are the **higher harmonics**. The same holds for a pipe open at both ends (there are antinodes at the open ends). A pipe closed at one end has a node at the closed end and an antinode at the open one, so $l = (2n - 1)\lambda/4$ and

$$\nu_n = (2n - 1)\,\frac{c}{4l},$$

that is, only odd multiples of the fundamental frequency.

:::premisli
Why does a pipe closed at one end have a lower fundamental note than an open pipe of the same length?
---
In a closed pipe only a quarter of a wavelength fits into the length in the fundamental mode ($\lambda_1 = 4l$), in an open one a half ($\lambda_1 = 2l$). At the same speed of sound the closed pipe has twice the wavelength and therefore half the frequency (an octave lower).
:::

### The Doppler effect

You often hear that a siren sounds higher because it is closer. But closeness changes only the loudness; the pitch depends on the direction of motion: the note is high all the time the vehicle is approaching and drops at the moment it passes by.

**9. The Doppler effect.** Let a source emit sound of frequency $\nu$ and let the speed of sound relative to still air be $c$. If the observer moves towards the source with speed $v_o$, and the source moves towards the observer with speed $v_i < c$ (both relative to the air and along the line joining them), the observer hears the frequency

$$\nu' = \nu\,\frac{c + v_o}{c - v_i}.$$

*Derivation:* the source emits a wavefront every period $1/\nu$ and meanwhile moves by $v_i/\nu$, so the spacing of the wavefronts ahead of it is $\lambda' = (c - v_i)/\nu$. The observer meets them with relative speed $c + v_o$, that is, with frequency $\nu' = (c + v_o)/\lambda'$. When they are moving apart, we insert negative speeds (the observer must be moving away more slowly than sound, otherwise the wavefronts do not catch up). Motion of the source compresses or stretches the spacing of the wavefronts (it changes the wavelength), while motion of the observer changes how often the observer meets the wavefronts. When the speed of the source is greater than $c$, a shock wave forms (Mach cone, sonic boom).

## Rešeni primeri

### Example 1 (easier)

A guitar string has a length of $0.65\,\mathrm{m}$ between its supports, its linear density is $4.0\,\mathrm{g/m}$ and it is stretched with a force of $120\,\mathrm{N}$. What is the speed of waves on the string, what is the fundamental frequency and what is the frequency of the second normal mode?

**Podatki:** $l = 0.65\,\mathrm{m}$, $\mu = 4.0\,\mathrm{g/m} = 4.0 \cdot 10^{-3}\,\mathrm{kg/m}$, $F = 120\,\mathrm{N}$, string fixed at both ends
**Iščemo:** the speed $c$, the frequencies $\nu_1$ and $\nu_2$

:::formula
$c = \sqrt{F/\mu}$, $\nu_n = n\,\dfrac{c}{2l}$
:::

**Rešitev:**

1. The speed is determined by the tension and the linear density of the string: $c = \sqrt{120\,\mathrm{N}/4.0 \cdot 10^{-3}\,\mathrm{kg/m}} = \sqrt{30\,000}\,\mathrm{m/s} \approx 173\,\mathrm{m/s}$.
2. In the fundamental mode the nodes are only at the ends: $\nu_1 = 173.2\,\mathrm{m/s}/(2 \cdot 0.65\,\mathrm{m}) \approx 133\,\mathrm{Hz}$; the wavelength is $\lambda_1 = 2l = 1.30\,\mathrm{m}$.
3. $\nu_2 = 2\nu_1 \approx 266\,\mathrm{Hz}$; the string then also has a node in the middle.
4. Answer: waves travel along the string at about $173\,\mathrm{m/s}$, the fundamental frequency is approximately $133\,\mathrm{Hz}$, and the second normal mode has a frequency of approximately $266\,\mathrm{Hz}$.

### Example 2

A pipe of length $0.50\,\mathrm{m}$ is closed at one end. The air in it has a temperature of $20\,^\circ\mathrm{C}$. What is the speed of sound in the air, what is the fundamental frequency of the pipe and what is the next natural frequency? For air take $\kappa = 1.4$, $M = 29\,\mathrm{g/mol}$ and $R = 8.314\,\mathrm{J/(mol\,K)}$.

**Podatki:** $l = 0.50\,\mathrm{m}$, one end closed, $T = 20\,^\circ\mathrm{C} = 293.15\,\mathrm{K}$, $\kappa = 1.4$, $M = 0.029\,\mathrm{kg/mol}$, $R = 8.314\,\mathrm{J/(mol\,K)}$
**Iščemo:** the speed of sound $c$, the frequencies $\nu_1$ and $\nu_2$

:::formula
$c = \sqrt{\kappa RT/M}$, closed pipe: $\nu_n = (2n - 1)\,\dfrac{c}{4l}$
:::

**Rešitev:**

1. Sound in air is adiabatic and the temperature is in kelvins: $c = \sqrt{1.4 \cdot 8.314 \cdot 293.15/0.029}\,\mathrm{m/s} \approx 343\,\mathrm{m/s}$.
2. Fundamental mode: a quarter of a wavelength fits into the length, $\lambda_1 = 4l = 2.0\,\mathrm{m}$, so $\nu_1 = 343\,\mathrm{m/s}/2.0\,\mathrm{m} \approx 172\,\mathrm{Hz}$.
3. The next normal mode has $l = 3\lambda/4$, so $\nu_2 = 3\nu_1 \approx 515\,\mathrm{Hz}$. A closed pipe does not have the frequency $2\nu_1$.
4. Answer: the speed of sound is about $343\,\mathrm{m/s}$, the fundamental frequency of the pipe is about $172\,\mathrm{Hz}$, and the next natural frequency is about $515\,\mathrm{Hz}$ (three times the fundamental).

### Example 3 (harder)

An ambulance with its siren on drives past an observer standing by the road. As the ambulance approaches, the observer hears a frequency of $760\,\mathrm{Hz}$, and as it moves away, $650\,\mathrm{Hz}$. The speed of sound is $340\,\mathrm{m/s}$ and the air is still. At what speed is the ambulance travelling, and what frequency does the siren emit? What frequency is heard by a cyclist riding towards the ambulance at $6.0\,\mathrm{m/s}$?

**Podatki:** $\nu_\mathrm{p} = 760\,\mathrm{Hz}$ (approaching), $\nu_\mathrm{o} = 650\,\mathrm{Hz}$ (moving away), $c = 340\,\mathrm{m/s}$, the observer is at rest ($v_o = 0$), the air is still; cyclist $v_o = 6.0\,\mathrm{m/s}$ towards the ambulance
**Iščemo:** the speed of the ambulance $v_i$, the frequency of the siren $\nu$, the frequency $\nu_\mathrm{k}$ heard by the cyclist

:::formula
Observer at rest: $\nu_\mathrm{p} = \nu\,\dfrac{c}{c - v_i}$, $\nu_\mathrm{o} = \nu\,\dfrac{c}{c + v_i}$; in general $\nu' = \nu\,\dfrac{c + v_o}{c - v_i}$, $\lambda' = \dfrac{c - v_i}{\nu}$
:::

**Rešitev:**

1. We divide the equations to get rid of the unknown $\nu$: $\dfrac{\nu_\mathrm{p}}{\nu_\mathrm{o}} = \dfrac{c + v_i}{c - v_i}$.
2. We solve for $v_i$: $\nu_\mathrm{p}(c - v_i) = \nu_\mathrm{o}(c + v_i)$, so $v_i = c\,\dfrac{\nu_\mathrm{p} - \nu_\mathrm{o}}{\nu_\mathrm{p} + \nu_\mathrm{o}} = 340\,\mathrm{m/s} \cdot \dfrac{110}{1410} \approx 26.5\,\mathrm{m/s}$.
3. Frequency of the siren: $\nu = \nu_\mathrm{p}\,(c - v_i)/c = 760\,\mathrm{Hz} \cdot 313.5/340 \approx 701\,\mathrm{Hz}$.
4. Check using the other equation: $\nu = \nu_\mathrm{o}\,(c + v_i)/c = 650\,\mathrm{Hz} \cdot 366.5/340 \approx 701\,\mathrm{Hz}$ ✓.
5. The cyclist is in front of the ambulance, where the wavelength is shortened: $\lambda' = (c - v_i)/\nu = c/\nu_\mathrm{p} = 340/760\,\mathrm{m} \approx 0.447\,\mathrm{m}$. The cyclist meets the wavefronts with relative speed $c + v_o = 346\,\mathrm{m/s}$, so $\nu_\mathrm{k} = (c + v_o)/\lambda' = 346 \cdot 760/340\,\mathrm{Hz} \approx 773\,\mathrm{Hz}$.
6. Answer: the ambulance is travelling at approximately $26.5\,\mathrm{m/s}$ (about $95\,\mathrm{km/h}$), the siren emits a frequency of approximately $701\,\mathrm{Hz}$, and the cyclist hears approximately $773\,\mathrm{Hz}$.

### Example 4: your turn

In a music shop the shop assistant is tuning a ukulele for a customer. The A string has a length of $0.35\,\mathrm{m}$ between its supports and a linear density of $0.40\,\mathrm{g/m}$, and its fundamental frequency should be $440\,\mathrm{Hz}$. With what force must it be stretched? By what percentage must the force be increased to raise the note by a semitone (a frequency $1.059$ times higher)?

**Podatki:** $l = 0.35\,\mathrm{m}$, $\mu = 0.40\,\mathrm{g/m} = 4.0 \cdot 10^{-4}\,\mathrm{kg/m}$, $\nu_1 = 440\,\mathrm{Hz}$, string fixed at both ends, semitone: $\nu' = 1.059\,\nu_1$
**Iščemo:** the force $F$ and the relative increase in the force for a semitone

:::formula
$\nu_1 = \dfrac{c}{2l}$, $c = \sqrt{F/\mu}$, so $F = \mu c^2$ and $F \propto \nu_1^2$
:::

**Rešitev:**

1. The string is fixed at both ends, so in the fundamental mode there is half a wavelength on it: $\lambda_1 = 2l = 0.70\,\mathrm{m}$.
2. We obtain the wave speed from the frequency and the wavelength: $c = \lambda_1\nu_1 = 0.70 \cdot 440\,\mathrm{m/s} = 308\,\mathrm{m/s}$.
3. Now you: from $c = \sqrt{F/\mu}$ express and calculate the force $F$.
4. Now you: by what percentage must the shop assistant increase the force so that the frequency increases $1.059$ times?

:::premisli
What is the force, and by how much must it be increased?
---
$F = \mu c^2 = 4.0 \cdot 10^{-4}\,\mathrm{kg/m} \cdot (308\,\mathrm{m/s})^2 \approx 37.9\,\mathrm{N}$. Since $\nu_1 \propto \sqrt{F}$, we have $F \propto \nu_1^2$: $1.059^2 \approx 1.12$, so the force must be increased by approximately $12\,\%$ (to about $42.6\,\mathrm{N}$).
:::

## Pogoste napake

- **Wave speed and particle velocity.** $c = \lambda\nu$ is the speed at which the disturbance propagates; the particles only oscillate about their positions. In sound, the air does not “travel” from the source to the ear.
- **The frequency changes at a boundary.** When a wave passes into another medium, its frequency stays the same (it is determined by the source), while its speed and wavelength change.
- **Decibels add up.** Two equally loud sources of $60\,\mathrm{dB}$ each do not give $120\,\mathrm{dB}$ but approximately $63\,\mathrm{dB}$: we must add the intensities, not the levels.
- **The distance between nodes.** Neighbouring nodes are $\lambda/2$ apart, not $\lambda$. That is why the fundamental wavelength of a string is $2l$.
- **A closed pipe and even harmonics.** A pipe closed at one end has only odd multiples of the fundamental frequency.
- **Signs in the Doppler effect.** Use common sense to check: on approach the frequency must be higher, on moving away lower. Motion of the source and motion of the observer at the same speed do not give the same result.

## Povzetek

- Sinusoidal wave: $s = s_0\sin(kx - \omega t)$, $k = 2\pi/\lambda$, $\omega = 2\pi\nu$, $c = \lambda\nu = \omega/k$.
- Wave equation $\partial^2s/\partial t^2 = c^2\,\partial^2s/\partial x^2$; string $c = \sqrt{F/\mu}$, gas $c = \sqrt{\kappa RT/M}$.
- Intensity $j = P/S$, point source $j = P/(4\pi r^2)$; level $L = 10\,\mathrm{dB}\log_{10}(j/j_0)$, $j_0 = 10^{-12}\,\mathrm{W/m^2}$.
- Standing wave $2s_0\sin kx\cos\omega t$: nodes at a spacing of $\lambda/2$; string and open pipe $\nu_n = nc/(2l)$, closed pipe $\nu_n = (2n - 1)c/(4l)$.
- Doppler effect: $\nu' = \nu(c + v_o)/(c - v_i)$, speeds positive on approach.

## Za izpit

You must be able to state:

- the definitions of wavelength, wavenumber, angular frequency and phase velocity, and the derivation of $c = \omega/k = \lambda\nu$;
- the derivation of the wave equation for a string with its assumptions, and the proof that $f(x - ct) + g(x + ct)$ is its solution;
- the standing wave as a sum of two opposite waves, and the derivation of the natural frequencies of a string and of open and closed pipes from the boundary conditions;
- the derivation of the speed of sound in a gas $c = \sqrt{\kappa RT/M}$ and why the compression is adiabatic;
- the Doppler formula with its conditions and derivation.

### Problem 1

A steel string of length $0.60\,\mathrm{m}$ and mass $3.0\,\mathrm{g}$ is fixed at both ends. At $20\,^\circ\mathrm{C}$ its second normal mode is in resonance with the fundamental note of a pipe that is $0.25\,\mathrm{m}$ long and closed at one end; the speed of sound at $20\,^\circ\mathrm{C}$ is $343\,\mathrm{m/s}$. With what force is the string stretched? The hall warms up to $30\,^\circ\mathrm{C}$, but the string does not change. How many beats per second do we hear when the string (second note) and the pipe sound together?

**Rešitev:**

1. The fundamental note of the closed pipe: $\nu_1 = c/(4l) = 343/(4 \cdot 0.25)\,\mathrm{Hz} = 343\,\mathrm{Hz}$.
2. The second note of the string is $\nu_2 = 2c_s/(2l_s) = c_s/l_s$; we set it equal to $343\,\mathrm{Hz}$: $c_s = 343\,\mathrm{Hz} \cdot 0.60\,\mathrm{m} = 205.8\,\mathrm{m/s}$.
3. Linear density: $\mu = 3.0 \cdot 10^{-3}\,\mathrm{kg}/0.60\,\mathrm{m} = 5.0 \cdot 10^{-3}\,\mathrm{kg/m}$.
4. The force from $c_s = \sqrt{F/\mu}$: $F = \mu c_s^2 = 5.0 \cdot 10^{-3} \cdot 205.8^2\,\mathrm{N} \approx 212\,\mathrm{N}$.
5. The speed of sound is proportional to $\sqrt{T}$: $c' = 343\,\mathrm{m/s} \cdot \sqrt{303.15/293.15} \approx 348.8\,\mathrm{m/s}$, so the pipe ($4l = 1.0\,\mathrm{m}$) has $\nu_1' = 348.8/1.0\,\mathrm{Hz} \approx 348.8\,\mathrm{Hz}$.
6. The frequency of the string depends only on $F$, $\mu$ and $l_s$, so it remains $343\,\mathrm{Hz}$. The beat frequency is the difference of the frequencies: $348.8 - 343 \approx 5.8\,\mathrm{Hz}$.
7. Answer: the string is stretched with a force of approximately $212\,\mathrm{N}$; in the warm hall we hear about $5.8$ beats per second.

### Problem 2

State the assumptions and derive the wave equation for a stretched string. Prove that $s = f(x - ct)$ is its solution, and from the boundary conditions derive the natural frequencies of a string fixed at both ends.

**Rešitev:**

1. Assumptions: a uniform string with linear density $\mu$, the force $F$ the same everywhere, small transverse displacements ($|\partial s/\partial x| \ll 1$, so $\sin\vartheta \approx \tan\vartheta = \partial s/\partial x$), no weight or damping.
2. At the ends of the piece $[x, x + \mathrm{d}x]$, forces $F$ act in the directions of the tangents; the transverse components are $F\,\partial s/\partial x$ at $x + \mathrm{d}x$ and $-F\,\partial s/\partial x$ at $x$.
3. The resultant is $F\,\frac{\partial^2s}{\partial x^2}\mathrm{d}x$ and the mass $\mu\,\mathrm{d}x$; Newton's law gives $\frac{\partial^2s}{\partial t^2} = \frac{F}{\mu}\frac{\partial^2s}{\partial x^2}$, so $c = \sqrt{F/\mu}$.
4. For $s = f(u)$, $u = x - ct$, we have $\partial s/\partial x = f'$, $\partial^2s/\partial x^2 = f''$, $\partial s/\partial t = -cf'$, $\partial^2s/\partial t^2 = c^2f''$; the equation is satisfied for every twice differentiable $f$.
5. The ansatz $s = X(x)\cos\omega t$ gives $X'' + k^2X = 0$ with $k = \omega/c$, so $X = A\sin kx + B\cos kx$.
6. $X(0) = 0$ gives $B = 0$; $X(l) = 0$ with $A \neq 0$ requires $\sin kl = 0$, so $k_n = n\pi/l$, $n = 1, 2, \dots$
7. Answer: $\nu_n = \dfrac{\omega_n}{2\pi} = \dfrac{ck_n}{2\pi} = n\,\dfrac{c}{2l}$.

### Problem 3

Justify whether an observer hears the same frequency if the source approaches an observer at rest with speed $v$ or if the observer approaches a source at rest with the same speed (the air is still). Support your answer with a calculation for $v = 34\,\mathrm{m/s}$, $c = 340\,\mathrm{m/s}$.

**Rešitev:**

1. Moving source: $\nu'/\nu = c/(c - v)$; moving observer: $\nu'/\nu = (c + v)/c$.
2. Difference: $\dfrac{c}{c - v} - \dfrac{c + v}{c} = \dfrac{c^2 - (c^2 - v^2)}{c(c - v)} = \dfrac{v^2}{c(c - v)} > 0$.
3. Calculation: $340/306 \approx 1.111$ and $374/340 = 1.100$; the difference is $34^2/(340 \cdot 306) \approx 0.011$.
4. Answer: no; motion of the source gives a higher frequency because it shortens the wavelength in the air, whereas motion of the observer only increases the rate at which wavefronts are met. For $v \ll c$ the difference shrinks to a term of order $(v/c)^2$; for sound, it is motion relative to the air that counts, not just the relative speed.

## Drugače: Na sliki

The first three normal modes of a string fixed at both ends (N = node, A = antinode):

:::risba graf
opis: The first three normal modes of a string fixed at both ends, drawn one below another as the envelopes of a standing wave; the horizontal axis is the position x/l from 0 to 1. For n = 1 the nodes are at the ends and the antinode is in the middle, l = λ/2. For n = 2 the nodes are at 0, 1/2 and 1, the antinodes at 1/4 and 3/4, l = λ. For n = 3 the nodes are at 0, 1/3, 2/3 and 1, the antinodes at 1/6, 1/2 and 5/6, l = 3λ/2.
x: -0,3 .. 1,52
y: 0,2 .. 9,8
višina: 240
oznake: ne
mreža: ne
črta: 0; 8 -> 1; 8 | siva
f: 8 + sin(pi*x) | modra | 0 .. 1
f: 8 - sin(pi*x) | modra črtkano | 0 .. 1
točka: 0; 8 | N | pod levo
točka: 1; 8 | N | pod desno
napis: 0,5; 9,45 | A
napis: -0,12; 8 | n = 1 | levo
napis: 1,13; 8 | l = λ/2 | desno
črta: 0; 5 -> 1; 5 | siva
f: 5 + sin(2*pi*x) | modra | 0 .. 1
f: 5 - sin(2*pi*x) | modra črtkano | 0 .. 1
točka: 0; 5 | N | pod levo
točka: 0,5; 5
napis: 0,5; 4,3 | N
točka: 1; 5 | N | pod desno
napis: 0,25; 6,5 | A
napis: 0,75; 6,5 | A
napis: -0,12; 5 | n = 2 | levo
napis: 1,13; 5 | l = λ | desno
črta: 0; 2 -> 1; 2 | siva
f: 2 + sin(3*pi*x) | modra | 0 .. 1
f: 2 - sin(3*pi*x) | modra črtkano | 0 .. 1
točka: 0; 2 | N | pod levo
točka: 0,3333; 2
točka: 0,6667; 2
napis: 0,3333; 1,1 | N
napis: 0,6667; 1,1 | N
točka: 1; 2 | N | pod desno
napis: 0,1667; 3,5 | A
napis: 0,5; 3,5 | A
napis: 0,8333; 3,5 | A
napis: -0,12; 2 | n = 3 | levo
napis: 1,13; 2 | l = 3λ/2 | desno
podnapis: A string fixed at both ends: N = node, A = antinode
:::

A closed pipe (closed on the left, open on the right):

:::risba graf
opis: The first two normal modes of a pipe that is closed at the left end and open at the right, drawn one below the other as envelopes of the displacement; the horizontal axis is the position x/l from 0 to 1. For n = 1 there is a node at the closed end and an antinode at the open one, l = λ/4. For n = 2 the nodes are at 0 and 2/3, the antinodes at 1/3 and 1, l = 3λ/4.
x: -0,3 .. 1,45
y: 0,2 .. 6,8
oznake: ne
mreža: ne
črta: 0; 5 -> 1; 5 | siva
črta: 0; 3,8 -> 0; 6,2 | debelo
f: 5 + sin(pi*x/2) | modra | 0 .. 1
f: 5 - sin(pi*x/2) | modra črtkano | 0 .. 1
točka: 0; 5 | N | pod levo
napis: 1; 6,5 | A
napis: -0,12; 5 | n = 1 | levo
napis: 1,06; 5 | l = λ/4 | desno
črta: 0; 2 -> 1; 2 | siva
črta: 0; 0,8 -> 0; 3,2 | debelo
f: 2 + sin(3*pi*x/2) | modra | 0 .. 1
f: 2 - sin(3*pi*x/2) | modra črtkano | 0 .. 1
točka: 0; 2 | N | pod levo
točka: 0,6667; 2
napis: 0,6667; 1,1 | N
napis: 0,3333; 3,5 | A
napis: 1; 3,5 | H
napis: -0,12; 2 | n = 2 | levo
napis: 1,06; 2 | l = 3λ/4 | desno
podnapis: A pipe closed on the left (thick line) and open on the right: N = node, A = antinode
:::

Picture the Doppler effect as circular wavefronts that the source emits every period. For a source at rest the circles are concentric. When the source moves to the right, the centre of each new circle is further to the right, so the circles in front of the source are crowded together (shorter wavelength, higher frequency) and those behind it are spread out.

## Drugače: Uporaba v stroki

**Doppler ultrasound in medicine.** Ultrasound of frequency $5\,\mathrm{MHz}$ is reflected from red blood cells moving at $0.30\,\mathrm{m/s}$ towards the probe; in soft tissue the speed of sound is about $1540\,\mathrm{m/s}$. The blood cells are first a moving observer and then a moving source, so the frequency shift is doubled: $\Delta\nu \approx 2\nu v/c = 2 \cdot 5 \cdot 10^6\,\mathrm{Hz} \cdot 0.30/1540 \approx 1.9\,\mathrm{kHz}$, which the instrument plays as sound.

**Non-destructive testing.** An ultrasonic flaw detector sends a pulse of frequency $5\,\mathrm{MHz}$ into a steel casting; in steel the speed of longitudinal waves is about $5900\,\mathrm{m/s}$. An echo from a crack that arrives after $10\,\mathrm{\mu s}$ means a depth of $d = ct/2 \approx 3\,\mathrm{cm}$. The wavelength $\lambda \approx 1.2\,\mathrm{mm}$ limits how small a flaw can still be detected.

**Measuring $\kappa$ of a gas.** In a resonance tube (Kundt's tube) we measure the spacing between nodes $d = \lambda/2$ at a known frequency and calculate $c = 2d\nu$ and $\kappa = Mc^2/(RT)$. In this way we distinguish monatomic gases ($\kappa = 5/3$) from diatomic ones ($7/5$).

**Noise in the workplace.** At a daily exposure level above $80\,\mathrm{dB}$ the employer must make hearing protection available to workers, and above $85\,\mathrm{dB}$ workers must wear it. Since intensities add, two machines of $83\,\mathrm{dB}$ each together give about $86\,\mathrm{dB}$.

## Drugače: Korak za korakom s številkami

A loudspeaker radiates uniformly in all directions with a sound power of $0.10\,\mathrm{W}$. What is the sound intensity level at a distance of $5.0\,\mathrm{m}$ and at a distance of $10\,\mathrm{m}$?

1. **Surface area of the sphere** at $5.0\,\mathrm{m}$: $4\pi r^2 = 4\pi \cdot 25\,\mathrm{m^2} \approx 314\,\mathrm{m^2}$.
2. **Intensity:** $j = 0.10\,\mathrm{W}/314\,\mathrm{m^2} \approx 3.2 \cdot 10^{-4}\,\mathrm{W/m^2}$.
3. **Ratio to the threshold:** $j/j_0 = 3.2 \cdot 10^{-4}/10^{-12} = 3.2 \cdot 10^{8}$.
4. **Level:** $L = 10\,\mathrm{dB} \cdot \log_{10}(3.2 \cdot 10^8) \approx 10\,\mathrm{dB} \cdot 8.505 \approx 85\,\mathrm{dB}$.
5. **At twice the distance** the intensity is four times smaller, $j \approx 8.0 \cdot 10^{-5}\,\mathrm{W/m^2}$, and the level is $L \approx 79\,\mathrm{dB}$.
6. **Rule:** twice the distance reduces the level by $10\,\mathrm{dB} \cdot \log_{10}4 \approx 6\,\mathrm{dB}$.

## Drugače: Bolj natančno

**D'Alembert's solution.** With the new variables $\xi = x - ct$ and $\eta = x + ct$ the wave equation becomes $\partial^2s/\partial\xi\,\partial\eta = 0$, whose general solution is $s = f(\xi) + g(\eta)$. The functions are determined by the initial shape and the initial velocity of the string.

**Normal modes and timbre.** The boundary value problem for the normal modes is solved in Problem 2. A general vibration of the string is a sum (Fourier series) of normal modes; the ratio of the amplitudes of the higher harmonics determines the timbre.

**Newton's error.** For air, Newton took the isothermal bulk modulus $K = p$ instead of the adiabatic one $K = \kappa p$ and obtained a speed $\sqrt{1.4} \approx 1.18$ times too small, that is, approximately $15\,\%$ too small.

**Doppler for light.** For light, where there is no medium, the relativistic formula holds, which depends only on the relative velocity.

## Preveri se

? Sound of frequency $680\,\mathrm{Hz}$ propagates at a speed of $340\,\mathrm{m/s}$. What is its wavelength?
- $2.0\,\mathrm{m}$
~ The ratio is inverted: $\lambda = c/\nu$, not $\nu/c$. Check the units: $\mathrm{Hz}/(\mathrm{m/s})$ is not a metre.
+ $0.50\,\mathrm{m}$
- $0.25\,\mathrm{m}$
~ You also divided by 2, as if you were calculating the wavelength on a string ($\lambda = 2l$). For a travelling wave simply $\lambda = c/\nu$.
> $\lambda = c/\nu = 340/680\,\mathrm{m} = 0.50\,\mathrm{m}$. $2.0\,\mathrm{m}$ is the inverted ratio.

? We increase the force with which a string is stretched to four times its value. How does the fundamental frequency change?
- It increases fourfold.
~ The frequency is proportional to the speed, and the speed to the square root of the force, not to the force itself.
+ It doubles.
- It stays the same.
~ The length of the string indeed does not change, but a greater force increases the wave speed and with it the frequency.
> $\nu_1 = c/(2l)$ and $c = \sqrt{F/\mu}$, so $\nu_1 \propto \sqrt{F}$; $\sqrt{4} = 2$.

? A pipe closed at one end has a fundamental frequency $\nu_1$. What is its next natural frequency?
- $2\nu_1$
~ That holds for a string and for an open pipe. The closed end must be a node and the open one an antinode, so there are no even multiples.
+ $3\nu_1$
- $4\nu_1$
~ $4\nu_1$ is also an even multiple; a closed pipe has only odd ones: $\nu_1$, $3\nu_1$, $5\nu_1$ …
> There is a node at the closed end and an antinode at the open one, so only odd multiples are possible: $\nu_1$, $3\nu_1$, $5\nu_1$ …

? The intensity of a sound increases to ten times its value. How does the sound intensity level change?
+ It increases by $10\,\mathrm{dB}$.
- It increases by $1\,\mathrm{dB}$.
~ You confused the bel and the decibel: ten times the intensity is $1$ bel, that is, $10\,\mathrm{dB}$.
- It increases tenfold.
~ The level is logarithmic: multiplying the intensity corresponds to adding to the level, not to multiplying the level.
> $\Delta L = 10\,\mathrm{dB} \cdot \log_{10}10 = 10\,\mathrm{dB}$. The level is logarithmic, so it is not multiplied by the same factor as the intensity.

? A neighbour boasts that his new loudspeaker with twice the sound power plays “twice as loud”. By how much does the sound intensity level increase at the same place?
+ By approximately $3\,\mathrm{dB}$.
- By approximately $6\,\mathrm{dB}$.
~ You used $20\,\mathrm{dB} \cdot \log_{10}$, which holds for a ratio of amplitudes, not intensities. $6\,\mathrm{dB}$ corresponds to four times the intensity; twice the power gives only twice the intensity at the same place.
- By $10\,\mathrm{dB}$.
~ You confused the sensation of loudness with intensity: “twice as loud” does mean about $10\,\mathrm{dB}$ more, but that is ten times the intensity, not twice.
> At the same place the intensity is proportional to the power, so $\Delta L = 10\,\mathrm{dB} \cdot \log_{10}2 \approx 3\,\mathrm{dB}$. For the sensation “twice as loud” about $10\,\mathrm{dB}$ are needed.

:::simboli
s | displacement of a particle in the wave | s(x, t) = s_0\sin(kx - \omega t) | m
s_0 | amplitude | | m
x | position along the direction of propagation | | m
t | time | | s
k | wavenumber | k = \frac{2\pi}{\lambda} | m^{-1}
\omega | angular frequency | \omega = 2\pi\nu | s^{-1}
c | wave speed | c = \frac{\omega}{k} = \lambda\nu | m/s | sound in air about 340 m/s
\lambda | wavelength | \lambda = \frac{c}{\nu} | m
\nu | frequency | | Hz | in the Doppler effect, the frequency of the source
\nu_n | n-th natural frequency | \nu_n = n\,\frac{c}{2l} | Hz | string or open pipe; closed at one end: (2n − 1)c/(4l)
\nu_1 | fundamental natural frequency | | Hz
\nu_\mathrm{p}, \nu_\mathrm{o} | frequency heard on approach and on moving away | | Hz
\nu' | frequency heard by the observer | \nu' = \nu\,\frac{c + v_o}{c - v_i} | Hz | Doppler effect
n | number of the normal mode | | – | n = 1, 2, 3, …
l | length of the string or pipe | | m
F | tension in the string | | N
\mu | linear density of the string | \mu = \frac{m}{l} | kg/m
m | mass of the string | | kg
\kappa | ratio of the specific heat capacities (adiabatic index) | | – | air: 1.4
R | universal gas constant | | J/(mol K) | 8.314 J/(mol K)
T | absolute temperature | | K
M | molar mass | | kg/mol | air: 0.029 kg/mol
j | energy flux density (intensity) | j = \frac{P}{S} | W/m^2 | point source: j = P/(4πr²)
S | area perpendicular to the direction of propagation | | m^2
j_0 | threshold of hearing | | W/m^2 | 10⁻¹² W/m²
P | power of the source | | W
r | distance from the source | | m
L | sound intensity level | L = 10\,\mathrm{dB} \cdot \log_{10}\frac{j}{j_0} | dB
v_o | speed of the observer towards the source | | m/s | relative to the air
v_i | speed of the source towards the observer | | m/s | relative to the air
:::
