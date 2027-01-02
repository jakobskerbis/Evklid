---
izvirnik: d961b7f1206d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A fellow student says in a tutorial: “Shear is simple. The shear force $T$ is distributed uniformly over the cross-section, like an axial force, so $\tau = T/A$. And because bending stresses are greatest at the edge, the shear is greatest there too.” Both claims sound reasonable and both are wrong. At the edge of the cross-section the shear stress is **zero**, and the greatest value is in the middle, for a rectangle as much as $50\,\%$ greater than $T/A$.

This is not an academic detail. Because of shear, timber beams split along the middle, glued beams fail in the glue, and welded steel beams in the welds between the flange and the web. When we build a hospital where beams carry heavy radiotherapy machines, or a timber ramp in front of a health centre, we must be able to calculate shear.

## Razlaga

### What we already know: normal stresses in bending

In bending with a moment $M$ about the principal centroidal axis $y$ the normal stresses are linear over the height of the cross-section:

$$\sigma_x = \frac{M\,z}{I_y},$$

where $z$ is the distance from the neutral axis and $I_y$ is the second moment of area of the cross-section. They are zero on the neutral axis and greatest at the edge. If the moment changes along the beam, the beam also carries a **shear force** $T = \mathrm{d}M/\mathrm{d}x$. Where in the cross-section are the shear stresses that carry it?

- **Normal stresses $\sigma_x$:** caused by the moment $M$; linear over the height, greatest at the edge, zero on the neutral axis.
- **Shear stresses $\tau_{xz}$:** caused by the shear force $T$; zero at the edge; for a rectangular cross-section parabolic over the height and greatest on the neutral axis.

Let us now justify this comparison.

### Why there is no shear at the edge

From the lesson on the state of stress we know that the shear stresses on perpendicular planes are equal: $\tau_{xz} = \tau_{zx}$. The top surface of the beam is free, there is no shear load on it, so $\tau_{zx} = 0$. Therefore at the edge of the cross-section $\tau_{xz} = 0$ too. The fellow student's first claim falls: the stress cannot be $T/A$ everywhere.

### Derivation: equilibrium of a cut-off piece

We cut a short piece of length $\mathrm{d}x$ out of the beam and also cut it lengthwise, at the height $z$. Let us look at the upper part with the area $A_o$ (the part of the cross-section above the cut).

1. The moment $M$ acts on the left face and $M + \mathrm{d}M$ on the right. The normal stresses on $A_o$ give the resultant $N_o = \int_{A_o}\frac{M\,\zeta}{I_y}\,\mathrm{d}A = \frac{M\,S_y}{I_y}$, where $S_y = \int_{A_o}\zeta\,\mathrm{d}A$ is the **first moment of area** of $A_o$ about the neutral axis.
2. On the right the resultant is $(M + \mathrm{d}M)S_y/I_y$. The difference $\mathrm{d}M\,S_y/I_y$ tends to push the piece along the beam.
3. Only the shear stress on the longitudinal cut of width $b$ can balance it: $\tau\,b\,\mathrm{d}x = \mathrm{d}M\,S_y/I_y$.
4. We divide by $b\,\mathrm{d}x$ and use $\mathrm{d}M/\mathrm{d}x = T$.

**Theorem (Zhuravskii).** Let the beam be straight and prismatic, the material linearly elastic and the bending about the principal axis $y$, and let Bernoulli's hypothesis hold for the normal stresses. If the shear stress is uniform over the width of the cut $b(z)$, then

$$\tau_{xz}(z) = \frac{T\,S_y(z)}{I_y\,b(z)},$$

where $S_y(z)$ is the first moment of area, about the neutral axis, of the part of the cross-section above (or below) the height $z$.

The assumption of uniformity over the width is good for narrow cross-sections and thin walls, and poor for wide slabs.

**Rectangle** $b \times h$. For a cut at the height $z$ we have $A_o = b(h/2 - z)$ with its centroid at $(h/2 + z)/2$, so $S_y = \frac{b}{2}\left(\frac{h^2}{4} - z^2\right)$. With $I_y = bh^3/12$:

$$\tau(z) = \frac{3T}{2bh}\left(1 - \frac{4z^2}{h^2}\right), \qquad \tau_{max} = \frac{3}{2}\,\frac{T}{A}.$$

:::risba skica
opis: On the left a rectangular cross-section of width b and height h with the neutral axis at mid-height. On the right the variation of the shear stress τ over the height z: a parabola that is zero at the top and bottom edges and greatest on the neutral axis, where τ max = 1.5 T/A.
območje: 0; -3 .. 12; 3
pravokotnik: 1; -2 .. 3; 2 | siva ozadje
pravokotnik: 1; -2 .. 3; 2 | debelo
črta: 1; 0 -> 8; 0 | črtkano siva
črta: 5; -2 -> 5; 2
črta: 5; -2 -> 5,7; -1,75 -> 6,31; -1,5 -> 6,83; -1,25 -> 7,25; -1 -> 7,58; -0,75 -> 7,81; -0,5 -> 7,95; -0,25 -> 8; 0 -> 7,95; 0,25 -> 7,81; 0,5 -> 7,58; 0,75 -> 7,25; 1 -> 6,83; 1,25 -> 6,31; 1,5 -> 5,7; 1,75 -> 5; 2 | oranžna debelo
puščica: 5; -1,5 -> 6,31; -1,5 | | | oranžna
puščica: 5; -1 -> 7,25; -1 | | | oranžna
puščica: 5; -0,5 -> 7,81; -0,5 | | | oranžna
puščica: 5; 0 -> 8; 0 | | | oranžna
puščica: 5; 0,5 -> 7,81; 0,5 | | | oranžna
puščica: 5; 1 -> 7,25; 1 | | | oranžna
puščica: 5; 1,5 -> 6,31; 1,5 | | | oranžna
napis: 2; 2,5 | cross-section | sredina
napis: 7,3; 1,6 | τ(z) | desno
napis: 5; 2,5 | τ = 0 | sredina
napis: 5; -2,5 | τ = 0 | sredina
napis: 8,2; 0 | τ_{max} = 1,5 T/A | desno
napis: 0,9; 0 | axis | levo
:::

For a solid circle the greatest stress (on the neutral axis) is $\tau_{max} = \frac{4}{3}\,\frac{T}{A}$, for a thin circular tube $\tau_{max} = 2\,\frac{T}{A}$.

:::premisli
We turn a rectangular timber beam from the upright position ($b = 10\,\mathrm{cm}$, $h = 20\,\mathrm{cm}$) to the flat position ($b = 20\,\mathrm{cm}$, $h = 10\,\mathrm{cm}$). How do the greatest normal stress and the greatest shear stress change for the same $M$ and $T$?
---
The shear stress stays the same: $\tau_{max} = 1.5\,T/A$ depends only on the area. The normal stress doubles, because the section modulus $bh^2/6$ is halved. Shear and bending respond differently to the shape of the cross-section.
:::

### Shear flow

With built-up cross-sections we are often interested not in the stress but in the force per unit length that the joint (glue, weld, bolts) must transfer.

**Definition.** The **shear flow** is the shear force per unit length of the beam on a longitudinal cut:

$$q = \tau\,b = \frac{T\,S_y}{I_y}.$$

The unit is $\mathrm{N/m}$ (or $\mathrm{N/mm}$). If the joint is made of bolts or nails with a load capacity of $F_1$ each, the spacing between them must be at most $s = F_1/q$.

**Thin-walled cross-sections.** In a wall of thickness $t$ we picture the shear flow $q = \tau t$ as a flow of water in a pipe, running along the centre line of the wall. In an I-section it runs horizontally in the flanges and increases from zero at the free edges towards the web, and in the web it runs vertically; at the junction the flows from the two halves of the flange add up. The web carries almost the entire shear force, so $\tau \approx T/(h_s t_s)$ is a good approximation.

:::premisli
Why is the shear stress in the flange of an I-section right next to the web much smaller than in the web just below the flange, although the first moment of area is almost the same at both places?
---
In the formula $\tau = T S_y/(I_y b)$, $b$ is the width of the cut. In the flange this is the width of the whole flange (for example $120\,\mathrm{mm}$), in the web only the web thickness ($6\,\mathrm{mm}$). With almost the same $S_y$ the stress in the web is therefore about $20$ times greater. (In the flange this is only the vertical component, averaged over the width of the flange; there the horizontal shear flow dominates.)
:::

## Rešeni primeri

### Example 1 (easier)

A timber beam of a canopy in front of a health centre has a rectangular cross-section $10\,\mathrm{cm} \times 20\,\mathrm{cm}$ (upright) and a shear force of $12\,\mathrm{kN}$ at the support. Calculate the average and the greatest shear stress, and the stress at a quarter of the height from the neutral axis.

**Podatki:** $b = 100\,\mathrm{mm}$, $h = 200\,\mathrm{mm}$, $T = 12\,\mathrm{kN}$, $z = h/4 = 50\,\mathrm{mm}$
**Iščemo:** $T/A$, $\tau_{max}$, $\tau(h/4)$

:::formula
$\tau(z) = \dfrac{3T}{2bh}\left(1 - \dfrac{4z^2}{h^2}\right)$, $\tau_{max} = \dfrac{3}{2}\,\dfrac{T}{A}$
:::

**Rešitev:**

1. Area: $A = 100 \cdot 200\,\mathrm{mm^2} = 20\,000\,\mathrm{mm^2}$.
2. Average: $T/A = 12\,000/20\,000\,\mathrm{MPa} = 0.60\,\mathrm{MPa}$.
3. Greatest (on the neutral axis): $\tau_{max} = 1.5 \cdot 0.60\,\mathrm{MPa} = 0.90\,\mathrm{MPa}$.
4. At $z = h/4$: $1 - 4 \cdot (1/4)^2 = 0.75$, so $\tau = 0.75 \cdot 0.90\,\mathrm{MPa} = 0.675\,\mathrm{MPa}$.
5. Answer: the average is $0.60\,\mathrm{MPa}$, the greatest stress $0.90\,\mathrm{MPa}$ on the neutral axis, $0.675\,\mathrm{MPa}$ at a quarter of the height, and zero at the edge. The shear strength of timber along the grain is only a few $\mathrm{MPa}$, so short, heavily loaded beams really can split along the middle.

### Example 2

A wheelchair ramp has a beam made of two timber planks $10\,\mathrm{cm} \times 10\,\mathrm{cm}$, laid one on top of the other and connected with bolts. The greatest shear force is $4.0\,\mathrm{kN}$, and one bolt transfers a shear force of $3.0\,\mathrm{kN}$. What is the shear flow in the joint and what is the greatest bolt spacing?

**Podatki:** $b = 100\,\mathrm{mm}$, $h = 200\,\mathrm{mm}$ (together), joint on the neutral axis, $T = 4.0\,\mathrm{kN}$, $F_1 = 3.0\,\mathrm{kN}$
**Iščemo:** $q$, $s$

:::formula
$q = \dfrac{T\,S_y}{I_y}$, $s = \dfrac{F_1}{q}$
:::

**Rešitev:**

1. Why shear flow: without the bolts the planks would slide over each other and each would carry load on its own; the bolts must transfer the force given by Zhuravskii's formula.
2. First moment of area of the upper plank about the neutral axis: $S_y = 100 \cdot 100 \cdot 50\,\mathrm{mm^3} = 5.0 \cdot 10^5\,\mathrm{mm^3}$.
3. Second moment of area of the whole: $I_y = 100 \cdot 200^3/12\,\mathrm{mm^4} \approx 6.67 \cdot 10^7\,\mathrm{mm^4}$.
4. Shear flow: $q = 4000 \cdot 5.0 \cdot 10^5/(6.667 \cdot 10^7)\,\mathrm{N/mm} \approx 30\,\mathrm{N/mm}$.
5. Spacing: $s = 3000/30\,\mathrm{mm} = 100\,\mathrm{mm}$.
6. Answer: the joint must transfer $30\,\mathrm{N}$ for every millimetre of length; the bolts must be at most $10\,\mathrm{cm}$ apart. Closer to midspan, where the shear force is smaller, they can be more widely spaced.

### Example 3 (harder)

A welded steel I-beam carries the floor under a radiotherapy machine in a hospital. The flanges are $120\,\mathrm{mm} \times 10\,\mathrm{mm}$ and the web $180\,\mathrm{mm} \times 6\,\mathrm{mm}$ (total height $200\,\mathrm{mm}$). At the support $T = 30\,\mathrm{kN}$. Calculate: a) $I_y$; b) the shear stress in the web just below the flange and on the neutral axis; c) what fraction of the shear force the web carries and how good the approximation $T/(h_s t_s)$ is; d) the shear flow in the welds between the flange and the web and the stress in two fillet welds with a throat thickness of $a = 3\,\mathrm{mm}$.

**Podatki:** $b_p = 120\,\mathrm{mm}$, $t_p = 10\,\mathrm{mm}$, $h_s = 180\,\mathrm{mm}$, $t_s = 6\,\mathrm{mm}$, $h = 200\,\mathrm{mm}$, $T = 30\,\mathrm{kN}$, two welds with $a = 3\,\mathrm{mm}$
**Iščemo:** $I_y$, $\tau$ just below the flange and $\tau_{max}$, the fraction carried by the web, $q$, $\tau_z$

:::formula
$\tau = \dfrac{T\,S_y}{I_y\,t_s}$, $q = \dfrac{T\,S_p}{I_y}$, $\tau_z = \dfrac{q}{2a}$
:::

**Rešitev:**

1. a) From the full rectangle we subtract the empty spaces beside the web: $I_y = (120 \cdot 200^3 - 114 \cdot 180^3)/12\,\mathrm{mm^4} \approx 2.46 \cdot 10^7\,\mathrm{mm^4}$.
2. b) First moment of area of the flange: $S_p = 120 \cdot 10 \cdot 95\,\mathrm{mm^3} = 1.14 \cdot 10^5\,\mathrm{mm^3}$ (the centroid of the flange is $95\,\mathrm{mm}$ from the axis).
3. Just below the flange (the width of the cut is $t_s$): $\tau = 30\,000 \cdot 1.14 \cdot 10^5/(2.4596 \cdot 10^7 \cdot 6)\,\mathrm{MPa} \approx 23.2\,\mathrm{MPa}$.
4. On the neutral axis we add the upper half of the web: $S_{max} = 1.14 \cdot 10^5 + 6 \cdot 90 \cdot 45 = 1.383 \cdot 10^5\,\mathrm{mm^3}$, so $\tau_{max} \approx 28.1\,\mathrm{MPa}$.
5. c) Over the web the stress varies parabolically from $23.2$ to $28.1\,\mathrm{MPa}$. The integral $\int \tau\,t_s\,\mathrm{d}z$ over the web gives about $0.953\,T$: the web carries $95\,\%$ of the shear force, the flanges the rest.
6. Approximation: $T/(h_s t_s) = 30\,000/(180 \cdot 6)\,\mathrm{MPa} \approx 27.8\,\mathrm{MPa}$, only $1\,\%$ below the exact $\tau_{max}$.
7. d) Shear flow at the junction of flange and web: $q = 30\,000 \cdot 1.14 \cdot 10^5/(2.4596 \cdot 10^7)\,\mathrm{N/mm} \approx 139\,\mathrm{N/mm}$.
8. Two welds with a total thickness of $2a = 6\,\mathrm{mm}$: $\tau_z = 139/6\,\mathrm{MPa} \approx 23.2\,\mathrm{MPa}$.
9. Answer: $I_y \approx 2.46 \cdot 10^7\,\mathrm{mm^4}$; in the web $23.2\,\mathrm{MPa}$ below the flange and $28.1\,\mathrm{MPa}$ on the axis; the web carries $95\,\%$ of the force; the welds transfer $139\,\mathrm{N/mm}$ with a stress of about $23\,\mathrm{MPa}$, which for structural steel is far below the limit.

### Example 4 – your turn

A titanium pin with a diameter of $6.0\,\mathrm{mm}$ in an external bone fixator carries a shear force of $600\,\mathrm{N}$. What are the average and the greatest shear stress in the cross-section?

**Podatki:** $d = 6.0\,\mathrm{mm}$, $T = 600\,\mathrm{N}$, solid circular cross-section
**Iščemo:** $T/A$, $\tau_{max}$

:::formula
$A = \dfrac{\pi d^2}{4}$, $\tau_{max} = \dfrac{4}{3}\,\dfrac{T}{A}$
:::

**Rešitev:**

1. Area: $A = \pi \cdot 6.0^2/4\,\mathrm{mm^2} \approx 28.3\,\mathrm{mm^2}$.
2. Average: $T/A = 600/28.27\,\mathrm{MPa} \approx 21.2\,\mathrm{MPa}$.
3. Calculate the greatest stress yourself and compare it with the average.

:::premisli
What is $\tau_{max}$?
---
$\tau_{max} = \frac{4}{3} \cdot 21.2\,\mathrm{MPa} \approx 28.3\,\mathrm{MPa}$, a third more than the average (for a rectangle the difference is a half). The pin is short, so shear matters more for it than for a slender beam.
:::

## Pogoste napake

- **$\tau = T/A$ everywhere.** This is only the average. At the edge the shear stress is zero (complementary shear stresses), and on the neutral axis it is $1.5$ times greater for a rectangle.
- **The greatest shear at the edge.** At the edge the normal stresses are greatest, but the shear stresses are zero. The shear is greatest where $S_y/b$ is greatest: for simple cross-sections on the neutral axis.
- **The wrong width $b$.** Into the formula we put the width of the cut at which we are calculating, not the width of the flange or of the whole section. Just below the flange of an I-section this is the web thickness.
- **First moment of area about the edge.** We calculate $S_y$ about the **neutral axis** (centroidal axis), not about the top edge or the centroid of the cut-off part.
- **Mixing up shear flow and stress.** $q$ is in $\mathrm{N/mm}$, $\tau$ in $\mathrm{MPa}$; we obtain the bolt spacing from $q$ and the check of the material from $\tau$.

## Povzetek

- The shear force $T = \mathrm{d}M/\mathrm{d}x$ causes shear stresses $\tau_{xz}$; at a free edge they are zero ($\tau_{xz} = \tau_{zx}$).
- Zhuravskii: $\tau = T S_y/(I_y b)$; $S_y$ is the first moment of area, about the neutral axis, of the part of the cross-section above the cut, $b$ the width of the cut.
- Rectangle: parabola, $\tau_{max} = 1.5\,T/A$; solid circle $\tfrac{4}{3}T/A$; thin tube $2T/A$.
- Shear flow $q = T S_y/I_y$ (N/m); spacing of the fasteners $s = F_1/q$.
- I-section: the web carries almost the entire shear force, $\tau \approx T/(h_s t_s)$; in the flanges the shear flow runs horizontally.
- Normal stresses are linear and greatest at the edge; shear stresses in a rectangular cross-section are parabolic and greatest on the neutral axis.

## Za izpit

You must be able to state:

- why the shear stress at a free edge of the cross-section is zero;
- the derivation of Zhuravskii's formula from the equilibrium of a cut-off piece, with all the assumptions;
- the variation of the shear stress over a rectangle and the proof that $\tau_{max} = 1.5\,T/A$ and that the resultant equals $T$;
- the definition of shear flow and the calculation of the spacing of bolts or nails, or of welds;
- the course of the shear flow in an I-section and why the web carries almost the entire shear force.

### Task 1

A glued timber T-beam has a flange $200\,\mathrm{mm} \times 40\,\mathrm{mm}$ and a web $60\,\mathrm{mm} \times 200\,\mathrm{mm}$ (total height $240\,\mathrm{mm}$); the flange is glued to the web over the full width of the web. The shear force is $15\,\mathrm{kN}$. a) Determine the position of the neutral axis and $I_y$. b) Calculate the shear stress in the glue and the greatest shear stress in the cross-section. c) The glue can withstand $1.0\,\mathrm{MPa}$. Does it hold, and what is the greatest allowable shear force?

**Rešitev:**

1. a) Areas: flange $8000\,\mathrm{mm^2}$, web $12\,000\,\mathrm{mm^2}$, together $20\,000\,\mathrm{mm^2}$.
2. Centroid from the top edge: $z_T = (8000 \cdot 20 + 12\,000 \cdot 140)/20\,000\,\mathrm{mm} = 92\,\mathrm{mm}$.
3. Parallel axis theorem: $I_y = 200 \cdot 40^3/12 + 8000 \cdot 72^2 + 60 \cdot 200^3/12 + 12\,000 \cdot 48^2 \approx 1.102 \cdot 10^8\,\mathrm{mm^4}$.
4. b) The glue is at the junction of flange and web, $40\,\mathrm{mm}$ from the top. First moment of area of the flange: $S_p = 8000 \cdot 72 = 576\,000\,\mathrm{mm^3}$.
5. The width of the cut in the glue is $60\,\mathrm{mm}$: $\tau_l = 15\,000 \cdot 576\,000/(1.102 \cdot 10^8 \cdot 60)\,\mathrm{MPa} \approx 1.31\,\mathrm{MPa}$.
6. The neutral axis lies $52\,\mathrm{mm}$ below the joint, in the web. First moment of area above it: $S_{max} = 576\,000 + 60 \cdot 52^2/2 = 657\,120\,\mathrm{mm^3}$ (check from below: $60 \cdot 148^2/2 = 657\,120\,\mathrm{mm^3}$).
7. $\tau_{max} = 15\,000 \cdot 657\,120/(1.102 \cdot 10^8 \cdot 60)\,\mathrm{MPa} \approx 1.49\,\mathrm{MPa}$.
8. c) $1.31\,\mathrm{MPa} > 1.0\,\mathrm{MPa}$: the glue does not hold. The stress is proportional to $T$, so $T_{allow} = 15\,\mathrm{kN} \cdot 1.0/1.307 \approx 11.5\,\mathrm{kN}$.
9. Answer: the neutral axis is $92\,\mathrm{mm}$ below the top, $I_y \approx 1.10 \cdot 10^8\,\mathrm{mm^4}$; in the glue there is $1.31\,\mathrm{MPa}$, and the greatest stress is $1.49\,\mathrm{MPa}$ in the web on the neutral axis; the glue does not hold, and the allowable force is about $11.5\,\mathrm{kN}$ (or a wider joint). Notice that the average $T/A_s$ over the web ($15\,000/12\,000 = 1.25\,\mathrm{MPa}$) underestimates the danger.

### Task 2

Derive Zhuravskii's formula for shear stresses in bending and state all the assumptions. For a rectangular cross-section derive the variation $\tau(z)$ and prove that the resultant of the shear stresses over the cross-section equals the shear force $T$.

**Rešitev:**

1. Assumptions: a straight prismatic beam, a linearly elastic material, bending about a principal axis, normal stresses $\sigma_x = Mz/I_y$ (Bernoulli) even in the presence of a shear force, shear stress uniform over the width of the cut.
2. We cut out a piece of length $\mathrm{d}x$ and cut it lengthwise at the height $z$; we look at the part with the area $A_o$ above the cut.
3. Resultant of the normal stresses on $A_o$: $N_o = \frac{M}{I_y}\int_{A_o}\zeta\,\mathrm{d}A = \frac{M S_y}{I_y}$; on the other face $\frac{(M + \mathrm{d}M)S_y}{I_y}$.
4. Equilibrium in the direction $x$: $\tau\,b\,\mathrm{d}x = \frac{\mathrm{d}M\,S_y}{I_y}$, and with $\mathrm{d}M/\mathrm{d}x = T$ it follows that $\tau = \frac{T S_y}{I_y b}$. Because shear stresses are complementary, this is also $\tau_{xz}$ in the cross-section.
5. Rectangle: $S_y(z) = b\left(\frac{h}{2} - z\right) \cdot \frac{1}{2}\left(\frac{h}{2} + z\right) = \frac{b}{2}\left(\frac{h^2}{4} - z^2\right)$.
6. We substitute $I_y = bh^3/12$: $\tau(z) = \frac{6T}{bh^3}\left(\frac{h^2}{4} - z^2\right) = \frac{3T}{2bh}\left(1 - \frac{4z^2}{h^2}\right)$.
7. Resultant: $\int_{-h/2}^{h/2}\tau\,b\,\mathrm{d}z = \frac{3T}{2h}\int_{-h/2}^{h/2}\left(1 - \frac{4z^2}{h^2}\right)\mathrm{d}z = \frac{3T}{2h}\left(h - \frac{h}{3}\right) = T$.
8. Answer: $\tau = T S_y/(I_y b)$; for a rectangle a parabola with its peak $1.5\,T/A$ on the neutral axis and zeros at the edges; the integral gives exactly $T$, which confirms that the derivation is correct.

## Drugače: Na sliki

Take a stack of sheets of paper and bend it. The sheets slide over each other and their ends become staggered. Now clip the stack together firmly: it no longer slides and is much stiffer. What the clips transfer is precisely the shear flow: the force that prevents sliding between the layers. The greatest sliding is between the two middle sheets, where the clips would have to be strongest, whereas at the top and bottom sheets there is no further layer for them to slide against.

Picture an I-section as a system of pipes:

:::risba skica
opis: The cross-section of an I-section with shear flow arrows. In the top flange the flow runs horizontally from both ends towards the web, in the web almost all the flow runs downwards, and in the bottom flange it splits from the web to both sides.
območje: 0; -1,2 .. 9,5; 7
pravokotnik: 1; 5 .. 8; 5,6
pravokotnik: 1; 0 .. 8; 0,6
pravokotnik: 4,2; 0,6 .. 4,8; 5
puščica: 1,2; 5,3 -> 4; 5,3 | | | oranžna
puščica: 7,8; 5,3 -> 5; 5,3 | | | oranžna
puščica: 4,5; 4,7 -> 4,5; 0,9 | | | oranžna debelo
puščica: 4; 0,3 -> 1,2; 0,3 | | | oranžna
puščica: 5; 0,3 -> 7,8; 0,3 | | | oranžna
napis: 4,5; 6,3 | flange: flow runs horizontally to the web | sredina
napis: 5; 3,2 | web: almost | desno
napis: 5; 2,5 | all the flow downwards | desno
napis: 4,5; -0,7 | bottom flange: the flow splits | sredina
:::

At the junction the flow from both halves of the flange pours into the web, like two tributaries into a river; in the bottom flange it splits again.

## Drugače: Uporaba v stroki

- **Timber and glued structures.** Short, heavily loaded timber beams and glued laminated timber beams often fail by shear along the grain near the supports, not by bending. The designer therefore checks $\tau_{max} = 1.5\,T/A$ at the supports.
- **Welded and composite beams.** The welds between the flange and the web, and the shear connectors between a steel beam and a concrete slab, are designed for the shear flow $q = TS/I$; near the supports the connectors are closer together than at midspan.
- **Hospitals and laboratories.** Beams under heavy equipment (radiotherapy accelerators, magnetic resonance scanners, concrete shielding walls) carry large concentrated forces and therefore large shear forces at the supports; local shear of the web is also checked there.
- **Medical devices and biomechanics.** For pins, screws and plates for fixing bones, and for dental implants, shear is important because the elements are short; the shear stresses in the bone next to an implant influence whether the bone around it is renewed or broken down.

## Drugače: Bolj natančno

**Shear centre.** For cross-sections that are not symmetric with respect to the direction of the load (for example a U-section), the resultant of the shear flow does not pass through the centroid. If the force does not act at the **shear centre**, the beam twists as well as bends. For a U-section the shear centre lies outside the cross-section, on the side of the web.

**Limits of the formula.** For wide flanges or cross-sections whose width changes rapidly, the shear stress is not uniform over the width; for a circle, at the edge of the cut it is even directed along the tangent to the circumference. Zhuravskii's formula gives the average over the width; exact values are given by the theory of elasticity or the finite element method.

**Shear deformation.** Shear also causes additional deflection. For slender beams (span more than about $10$ times the height) it is negligible, but not for short, deep beams or sandwich panels with a soft core; there we use Timoshenko beam theory.

## Preveri se

? Which statement about shear stresses in the bending of a rectangular beam is correct?
- The shear stress is uniform over the cross-section, $\tau = T/A$.
~ $T/A$ is only the average; the stress varies parabolically over the height.
- The shear stress is greatest at the top and bottom edges.
~ At the edge the shear is zero, because there is no shear load on the free surface; it is the normal stresses that are greatest there.
+ The shear stress is greatest on the neutral axis and equals $1.5\,T/A$.
> From $\tau = TS_y/(I_y b)$: $S_y$ is greatest for a cut on the neutral axis (parts beyond it would already reduce it), and the width $b$ is the same everywhere.

? A rectangular beam $8\,\mathrm{cm} \times 25\,\mathrm{cm}$ carries a shear force of $20\,\mathrm{kN}$. What is the greatest shear stress?
- $1.0\,\mathrm{MPa}$
~ This is the average $T/A$; the factor $1.5$ is missing.
+ $1.5\,\mathrm{MPa}$
- $2.0\,\mathrm{MPa}$
~ You used the factor $2$ for a thin tube; for a rectangle it is $1.5$.
> $A = 80 \cdot 250 = 20\,000\,\mathrm{mm^2}$, $\tau_{max} = 1.5 \cdot 20\,000/20\,000\,\mathrm{MPa} = 1.5\,\mathrm{MPa}$.

? A student calculates the shear just below the flange of an I-section: “$S_y$ of the flange is $1.14 \cdot 10^5\,\mathrm{mm^3}$, $I_y = 2.46 \cdot 10^7\,\mathrm{mm^4}$, $T = 30\,\mathrm{kN}$, width $b = 120\,\mathrm{mm}$, so $\tau \approx 1.2\,\mathrm{MPa}$.” Where is the mistake?
- wrong first moment of area
~ $S_y$ of the flange is correct: $120 \cdot 10 \cdot 95\,\mathrm{mm^3}$.
+ wrong width of the cut
- wrong second moment of area
~ $I_y$ of the whole cross-section is correct.
> Just below the flange the cut is in the web, $b = t_s = 6\,\mathrm{mm}$: $\tau \approx 23\,\mathrm{MPa}$. With $b = 120\,\mathrm{mm}$ it is the stress in the flange that has been calculated.

? Compare the greatest shear stress for the same shear force and the same area: solid rectangle, solid circle, thin circular tube. Which order (from the smallest to the greatest) is correct?
- rectangle, circle, tube
~ For a circle the factor is $4/3 \approx 1.33$, for a rectangle $1.5$; so the circle has a smaller stress than the rectangle.
+ circle, rectangle, tube
- tube, circle, rectangle
~ A thin tube has the factor $2$, the greatest of all three.
> The factors are $1.5$ (rectangle), $4/3$ (circle) and $2$ (tube).

? A carpenter fastens two planks on top of each other with nails, driving them in evenly every $20\,\mathrm{cm}$ along the whole length of a simply supported beam with a uniform load. What would an engineer advise him?
- He should put the nails closer together at midspan, where the moment is greatest.
~ The moment determines the normal stresses; the shear flow is proportional to the shear force, which is zero at midspan.
+ He should put the nails closer together near the supports, where the shear force is greatest.
- The spacing does not matter, because the shear flow is constant along the length.
~ With a uniform load the shear force changes linearly from the support to midspan, and the shear flow with it.
> $q = TS_y/I_y$ is proportional to $T$; it is greatest at the supports and zero at midspan.

:::simboli
\sigma_x | normal stress in bending | \sigma_x = \frac{M\,z}{I_y} | MPa
\tau, \tau_{xz} | shear stress in the cross-section | \tau = \frac{T\,S_y}{I_y\,b} | MPa
\tau_{zx} | shear stress on a longitudinal plane | \tau_{zx} = \tau_{xz} | MPa
\tau_{max} | greatest shear stress | | MPa
\tau_l | shear stress in the glue | | MPa
\tau_z | stress in the welds | \tau_z = \frac{q}{2a} | MPa
M | bending moment | | N\,mm
T | shear force | T = \frac{\mathrm{d}M}{\mathrm{d}x} | N
T_{allow} | allowable shear force | | N
I_y | second moment of area of the cross-section | | mm^4
S_y | first moment of area of the cut-off part | | mm^3 | about the neutral axis
S_p | first moment of area of the flange | | mm^3
S_{max} | first moment of area at the neutral axis | | mm^3
b | width of the cut | | mm
h | height of the cross-section | | mm
z | distance from the neutral axis | | mm
\zeta | distance of a point of the area from the neutral axis | | mm
A | area of the cross-section | | mm^2
A_o | area of the cut-off part | | mm^2
N_o | resultant of the normal stresses on the cut-off part | N_o = \frac{M\,S_y}{I_y} | N
q | shear flow | q = \frac{T\,S_y}{I_y} | N/mm
F_1 | load capacity of one fastener | | N
s | spacing of the fasteners | s = \frac{F_1}{q} | mm
h_s, t_s | height and thickness of the web | | mm
b_p, t_p | width and thickness of the flange | | mm
a | throat thickness of the fillet weld | | mm
d | diameter of the pin | | mm
z_T | position of the centroid from the top | | mm
x | position along the beam | | mm
:::
