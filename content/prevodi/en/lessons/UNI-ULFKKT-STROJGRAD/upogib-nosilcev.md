---
izvirnik: f7a627a25cbc
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The femur, the strongest bone in the body, is hollow in the middle. It contains bone marrow; the load-bearing part is only a tube with a thick wall. This sounds like poor design: why would nature waste space where there could be solid bone?

The surprise is that it is the other way round. If we made a solid cylinder from the same amount of bone tissue, it would be **weaker** in bending: under the same load, the stress in it would be about $1.7$ times larger. A hollow bone is both lighter and stronger.

In walking, running or falling, the femur is bent, not just compressed. The same is true of dental bridges, bone plates after a fracture, the arms of hospital beds and ceiling hoists for patients. All of these are **beams**: long elements loaded by forces perpendicular to their axis. Once you understand bending, you also understand why bone is hollow.

## Razlaga

**1. Is $\sigma = F/A$ enough?** In axial loading the stress is uniform over the cross-section, $\sigma = F/A$. What if we use the same formula here? Then only the area of the cross-section would count: removing material from the middle of a bone would always weaken it, and the shape would not matter.

The answer comes from a plastic ruler, $30\,\mathrm{mm}$ wide and $2\,\mathrm{mm}$ thick. We clamp it to a table so that it sticks out $150\,\mathrm{mm}$ beyond the edge, and press on its end with a finger with a force of $5\,\mathrm{N}$. According to $F/A$, $\sigma = \dfrac{5\,\mathrm{N}}{60\,\mathrm{mm^2}} \approx 0.08\,\mathrm{MPa}$. That is too little for the plastic even to notice. Yet the ruler bends visibly, and at a slightly larger force it snaps. The correct calculation below gives $37.5\,\mathrm{MPa}$, which is $450$ times more. So the $F/A$ calculation misses the point.

**2. What happens in a cross-section.** We cut the beam in our mind at the position $x$. For the part to stay in equilibrium, two things must act in the cross-section:

- the **shear force** $T$: the sum of all external forces perpendicular to the axis on one side of the cross-section;
- the **bending moment** $M$: the sum of the moments of these forces about the cross-section.

Sign convention: $T > 0$ if the resultant of the external forces on the part to the left of the cross-section points upwards; $M > 0$ if it bends the beam so that the lower fibres are in tension (a “smile”). By the law of action and reaction, the internal force and moment on the right-hand part are equal in size and opposite in direction, so it does not matter which part we look at.

The ruler is a **cantilever**, a beam fixed at one end. If $a$ is the distance from the free end to the cross-section, then $T = F$ everywhere and $M = F \cdot a$ (in size; the upper fibres are in tension, so by the convention $M < 0$). The moment is zero under the finger and greatest at the fixed end, $M_\mathrm{max} = F L = 5\,\mathrm{N} \cdot 150\,\mathrm{mm} = 750\,\mathrm{N\,mm}$.

:::premisli
You place a heavy bag on the end of your outstretched arm. Where in the arm (treated as a cantilever) is the bending moment greatest: in the wrist, the elbow or the shoulder? How many times larger is it in the shoulder than in the elbow if the elbow is halfway between the shoulder and the bag?
---
In the shoulder. There the lever arm to the bag is longest, and $M = F \cdot a$ grows with the distance from the load. The lever arm to the shoulder is twice as long as to the elbow, so the moment in the shoulder is twice as large. That is why the shoulder muscles get tired, not the wrist.
:::

**3. A simply supported beam.** A beam on two supports with span $L$ and a force $F$ in the middle has a reaction $F/2$ at each support. To the left of the force, only the reaction acts on the left-hand part, $T = +F/2$. To the right of the force it is joined by $F$ acting downwards, so $T = F/2 - F = -F/2$. The variation of $T$ and $M$:

| position | $T$ | $M$ |
|---|---|---|
| left support | $+F/2$ | $0$ |
| just to the left of the force | $+F/2$ | grows linearly to $FL/4$ |
| just to the right of the force | $-F/2$ | $FL/4$, then falls |
| right support | $-F/2$ | $0$ |

**Theorem (differential relations).** Let only a continuously distributed transverse load $q(x)$ (force per unit length, positive downwards) act on a section of the beam, with no point forces or moments. Then on this section

$$\frac{\mathrm{d}T}{\mathrm{d}x} = -q, \qquad \frac{\mathrm{d}M}{\mathrm{d}x} = T.$$

*Proof.* We cut out an element of length $\mathrm{d}x$. On the left act $T$ and $M$, on the right $T + \mathrm{d}T$ and $M + \mathrm{d}M$, and on the element also $q\,\mathrm{d}x$. Equilibrium of vertical forces gives $T - q\,\mathrm{d}x - (T + \mathrm{d}T) = 0$, that is, $\mathrm{d}T = -q\,\mathrm{d}x$. Equilibrium of moments about the right-hand edge gives $M + T\,\mathrm{d}x - q\,\mathrm{d}x \cdot \mathrm{d}x/2 - (M + \mathrm{d}M) = 0$; we neglect the second-order term and get $\mathrm{d}M = T\,\mathrm{d}x$. Under a point force $F$ the shear force jumps by $F$, and the moment has a kink there.

Consequence: where the shear force changes sign, the moment has an extremum. The critical cross-section is where $|M|$ is greatest, not necessarily where the force acts.

**Uniform load.** A simply supported beam of span $L$ with load $q$ has reactions $qL/2$. Therefore $T(x) = qL/2 - qx$ and $M(x) = qLx/2 - qx^2/2$. The shear force is zero at $x = L/2$, where $M_\mathrm{max} = qL^2/8$.

**4. Bending stress.** A bent ruler has stretched fibres on one side and shortened fibres on the other. In between is a layer that is neither stretched nor shortened: the **neutral axis**, which for a symmetrical cross-section is at mid-height.

**Theorem (Navier's equation).** Let the beam be straight and prismatic, made of a homogeneous linearly elastic material and bent by a moment $M$ (with no axial force) in the plane of symmetry of the cross-section, and let the cross-sections remain plane and perpendicular to the bent axis (Bernoulli's hypothesis). Then the neutral axis passes through the centroid of the cross-section, and the normal stress at a distance $y$ from it is

$$\sigma = \frac{M\,y}{I}, \qquad I = \int_A y^2\,\mathrm{d}A.$$

*Proof.* With a radius of curvature $\rho$, a fibre at a distance $y$ is strained by $\varepsilon = y/\rho$, and by Hooke's law $\sigma = E y/\rho$. There is no axial force: $\int_A \sigma\,\mathrm{d}A = (E/\rho)\int_A y\,\mathrm{d}A = 0$, so the first moment of area about the neutral axis is zero and the axis passes through the centroid. The moment of the internal forces is $M = \int_A \sigma y\,\mathrm{d}A = E I/\rho$. From the two equations it follows that $\sigma = M y/I$.

Here $I$ is the **second moment of area** of the cross-section (in $\mathrm{mm^4}$) about the neutral axis; it tells us how much material lies far from it. The greatest stress is in the outermost fibre, $y = h/2$:

$$\sigma_\mathrm{max} = \frac{M}{W}, \quad W = \frac{I}{h/2}$$

$W$ is the **section modulus** (in $\mathrm{mm^3}$). For a rectangle of width $b$ and height $h$ we have $I = \dfrac{b h^3}{12}$ and $W = \dfrac{b h^2}{6}$. For the ruler: $W = \dfrac{30 \cdot 2^2}{6}\,\mathrm{mm^3} = 20\,\mathrm{mm^3}$ and $\sigma_\mathrm{max} = \dfrac{750}{20}\,\mathrm{MPa} = 37.5\,\mathrm{MPa}$. This is the corrected calculation from step 1.

:::premisli
You turn the ruler on its edge, so that $h = 30\,\mathrm{mm}$ and $b = 2\,\mathrm{mm}$. The area is the same. By what factor does the greatest stress change under the same force?
---
It falls to one fifteenth. $W = \dfrac{2 \cdot 30^2}{6} = 300\,\mathrm{mm^3}$ instead of $20\,\mathrm{mm^3}$, so $\sigma_\mathrm{max} = 2.5\,\mathrm{MPa}$. The height counts squared, the width only linearly.
:::

**5. Back to bone.** Material near the neutral axis carries almost nothing, because there $y \approx 0$. Material far from it carries the most. A tube therefore makes better use of the bone tissue than a solid cylinder. For a circle of diameter $d$ we have $W = \dfrac{\pi d^3}{32}$, and for a tube with outer diameter $D$ and inner diameter $d$, $W = \dfrac{\pi (D^4 - d^4)}{32\,D}$.

## Rešeni primeri

### Example 1: a monitor arm by the bed

On the wall of an intensive care unit there is a horizontal arm of length $0.5\,\mathrm{m}$. At its free end it carries a monitor with a weight of $80\,\mathrm{N}$. We neglect the arm's own weight. What are the shear force and the bending moment at the wall and in the middle of the arm?

**Podatki:** $L = 0.5\,\mathrm{m}$, $F = 80\,\mathrm{N}$ at the free end, cantilever
**Iščemo:** $T$ and $M$ at the wall and in the middle

:::formula
Cantilever with a force at the end: $T = F$, $\quad M = F \cdot a$ ($a$ is the distance from the force to the cross-section)
:::

**Rešitev:**

1. Shear force: between any cross-section and the free end there is only the monitor, so $T = 80\,\mathrm{N}$ everywhere.
2. In the middle $a = 0.25\,\mathrm{m}$: $M = 80\,\mathrm{N} \cdot 0.25\,\mathrm{m} = 20\,\mathrm{N\,m}$.
3. At the wall $a = 0.5\,\mathrm{m}$: $M = 80\,\mathrm{N} \cdot 0.5\,\mathrm{m} = 40\,\mathrm{N\,m}$.
4. Answer: $T = 80\,\mathrm{N}$ along the whole length; the moment is $20\,\mathrm{N\,m}$ in the middle and $40\,\mathrm{N\,m}$ at the wall. The upper fibres are in tension; the arm would break at the wall.

### Example 2: a dental bridge

A metal-ceramic bridge replaces a missing tooth and rests on two prepared teeth (supports) with a span of $20\,\mathrm{mm}$. During chewing a force of $300\,\mathrm{N}$ acts on its middle. The cross-section of the bridge is approximately rectangular, $4\,\mathrm{mm}$ wide and $5\,\mathrm{mm}$ high. What is the greatest bending stress?

**Podatki:** $L = 20\,\mathrm{mm}$, $F = 300\,\mathrm{N}$ in the middle, $b = 4\,\mathrm{mm}$, $h = 5\,\mathrm{mm}$
**Iščemo:** $\sigma_\mathrm{max}$

:::formula
$M_\mathrm{max} = \dfrac{F L}{4}$, $\quad W = \dfrac{b h^2}{6}$, $\quad \sigma_\mathrm{max} = \dfrac{M_\mathrm{max}}{W}$
:::

**Rešitev:**

1. The reactions at the supports are $150\,\mathrm{N}$ each, so $T = \pm 150\,\mathrm{N}$.
2. The moment is greatest under the force: $M_\mathrm{max} = \dfrac{300 \cdot 20}{4}\,\mathrm{N\,mm} = 1500\,\mathrm{N\,mm}$.
3. Section modulus: $W = \dfrac{4 \cdot 5^2}{6}\,\mathrm{mm^3} \approx 16.67\,\mathrm{mm^3}$.
4. Stress: $\sigma_\mathrm{max} = \dfrac{1500\,\mathrm{N\,mm}}{16.67\,\mathrm{mm^3}} \approx 90\,\mathrm{MPa}$, since $1\,\mathrm{N/mm^2} = 1\,\mathrm{MPa}$.
5. Answer: the greatest stress is approximately $90\,\mathrm{MPa}$, tensile, on the lower side in the middle of the span, under the force.

### Example 3: hollow or solid bone

We simplify the middle part of the femur to a tube with an outer diameter of $30\,\mathrm{mm}$ and an inner diameter of $18\,\mathrm{mm}$. In a fall, a bending moment of $150\,\mathrm{N\,m}$ acts on it. (a) What is the greatest stress? (b) What would it be in a solid cylinder with the same cross-sectional area (and therefore the same mass)? (c) What diameter would a solid cylinder need for the stress to be the same as in the tube, and how many times heavier would it be?

**Podatki:** $D = 30\,\mathrm{mm}$, $d = 18\,\mathrm{mm}$, $M = 150\,\mathrm{N\,m}$, a solid cylinder with the same area or with the same $W$
**Iščemo:** $\sigma_\mathrm{max}$ in the tube and in the solid cylinder, the diameter $d_2$ of the cylinder with the same stress, the ratio of the masses

:::formula
$A = \dfrac{\pi}{4}(D^2 - d^2)$, $\quad W_\mathrm{tube} = \dfrac{\pi (D^4 - d^4)}{32\,D}$

$W_\mathrm{cyl} = \dfrac{\pi d_\mathrm{v}^3}{32}$, $\quad d_2 = \sqrt[3]{\dfrac{32\,W_\mathrm{tube}}{\pi}}$
:::

**Rešitev:**

1. Units: $M = 150\,\mathrm{N\,m} = 150\,000\,\mathrm{N\,mm}$, so that the stress is in $\mathrm{MPa}$.
2. Area of the tube: $A = \dfrac{\pi}{4}(30^2 - 18^2)\,\mathrm{mm^2} \approx 452\,\mathrm{mm^2}$.
3. Solid cylinder with the same area: $d_\mathrm{v}^2 = 30^2 - 18^2 = 576$, that is, $d_\mathrm{v} = 24\,\mathrm{mm}$.
4. Tube: $W_\mathrm{tube} = \dfrac{\pi (30^4 - 18^4)}{32 \cdot 30}\,\mathrm{mm^3} \approx 2307\,\mathrm{mm^3}$, so $\sigma = \dfrac{150\,000}{2307}\,\mathrm{MPa} \approx 65\,\mathrm{MPa}$.
5. Solid cylinder: $W_\mathrm{cyl} = \dfrac{\pi \cdot 24^3}{32}\,\mathrm{mm^3} \approx 1357\,\mathrm{mm^3}$, $\sigma = \dfrac{150\,000}{1357}\,\mathrm{MPa} \approx 110.5\,\mathrm{MPa}$. This is $1.7$ times more than in the tube, although the mass is the same.
6. The reverse question: the same stress with the same $M$ means the same $W$, that is, $\pi d_2^3/32 = 2307\,\mathrm{mm^3}$ and $d_2 = \sqrt[3]{32 \cdot 2307/\pi}\,\mathrm{mm} \approx 28.6\,\mathrm{mm}$.
7. Area of such a cylinder: $\pi \cdot 28.64^2/4\,\mathrm{mm^2} \approx 644\,\mathrm{mm^2}$; the ratio of the masses is the ratio of the areas, $644/452 \approx 1.42$.
8. Answer: the greatest stress is about $65\,\mathrm{MPa}$ in the tube and about $110.5\,\mathrm{MPa}$ in a solid cylinder of the same mass; a solid cylinder with the same stress would need a diameter of $28.6\,\mathrm{mm}$ and would be about $42\,\%$ heavier. For the same mass a hollow bone is stronger, and for the same strength it is lighter.

## Pogoste napake

- **Stress from $F/A$.** In bending the stress is not uniform. It grows from zero on the neutral axis to $M/W$ at the edge and can be a hundred times larger than $F/A$. Use the formula $F/A$ only for axial loading.
- **The critical cross-section is under the force.** In a cantilever $M$ is zero under the force and greatest at the fixed end. First draw the variation of $M$, and only then look for the critical cross-section.
- **“Same area, same strength.”** The section modulus depends on the shape: $W = bh^2/6$ grows with the square of the height. A flat and an upright cross-section with the same area can differ by more than a factor of ten.
- **Mixing $\mathrm{N\,m}$ and $\mathrm{mm}$.** If you insert $M$ in $\mathrm{N\,m}$ and $W$ in $\mathrm{mm^3}$, you get a stress that is $1000$ times too small. Convert $M$ to $\mathrm{N\,mm}$.
- **$M_\mathrm{max} = FL$ for every beam.** This holds only for a cantilever with a force at the end. For a simply supported beam with a force in the middle $M_\mathrm{max} = FL/4$.

## Povzetek

- A beam is loaded perpendicular to its axis; in a cross-section there is a shear force $T$ and a bending moment $M$, which we obtain from the equilibrium of a part of the beam.
- Cantilever with a force at the end: $T = F$, $M_\mathrm{max} = FL$ at the fixed end. Simply supported beam with a force in the middle: $T = \pm F/2$, $M_\mathrm{max} = FL/4$ under the force.
- $\dfrac{\mathrm{d}M}{\mathrm{d}x} = T$: the moment has a peak where $T$ changes sign.
- Bending stress: $\sigma = My/I$, linear over the height, zero on the neutral axis; $\sigma_\mathrm{max} = M/W$.
- Rectangle: $W = bh^2/6$; circle: $W = \pi d^3/32$; tube: $W = \pi(D^4 - d^4)/(32D)$.
- Material far from the neutral axis carries the most, so tubes and I-sections are efficient. Calculate in $\mathrm{N}$, $\mathrm{mm}$, $\mathrm{MPa}$.

## Za izpit

You must be able to state:

- the definitions of the shear force and the bending moment in a cross-section, with the sign convention;
- the differential relations $\mathrm{d}T/\mathrm{d}x = -q$ and $\mathrm{d}M/\mathrm{d}x = T$ with their condition (a section without point loads) and the proof from the equilibrium of an element; what happens under a point force;
- Navier's equation $\sigma = My/I$ with all its assumptions, and the proof that the neutral axis passes through the centroid;
- the derivation of $I = bh^3/12$ and $W = bh^2/6$ for a rectangle, and $W$ for a circle and a tube;
- the sizing procedure: reactions, the variation of $T$ and $M$, the critical cross-section, the condition $M_\mathrm{max}/W \le \sigma_\mathrm{allow}$.

### Task 1

A simply supported wooden beam with a span of $4\,\mathrm{m}$ (supports $A$ on the left and $B$ on the right) carries a uniform load of $3\,\mathrm{kN/m}$ along its whole length and a point force of $6\,\mathrm{kN}$ at a distance of $1\,\mathrm{m}$ from support $A$. The cross-section is rectangular with a height equal to twice the width. (a) Calculate the reactions. (b) Determine the variation of the shear force and find the critical cross-section. (c) What is the greatest bending moment? (d) What are the smallest width and height if the allowable stress of the wood is $10\,\mathrm{MPa}$?

**Rešitev:**

1. Equilibrium of moments about $A$: $4B = 3 \cdot 4 \cdot 2 + 6 \cdot 1 = 30$, so $B = 7.5\,\mathrm{kN}$. Equilibrium of forces: $A = 12 + 6 - 7.5 = 10.5\,\mathrm{kN}$.
2. On $0 < x < 1\,\mathrm{m}$: $T = 10.5 - 3x$, just to the left of the force $T = 7.5\,\mathrm{kN}$. Under the force $T$ jumps by $6\,\mathrm{kN}$ to $1.5\,\mathrm{kN}$.
3. On $x > 1\,\mathrm{m}$: $T = 1.5 - 3(x - 1)$, which is zero at $x = 1.5\,\mathrm{m}$. Since $\mathrm{d}M/\mathrm{d}x = T$, the moment has a maximum there: this is the critical cross-section (not under the force).
4. $M(1.5) = 10.5 \cdot 1.5 - 3 \cdot 1.5^2/2 - 6 \cdot 0.5 = 9.375\,\mathrm{kN\,m}$. For comparison, under the force: $M(1) = 10.5 - 1.5 = 9\,\mathrm{kN\,m}$.
5. Required section modulus: $W \ge M_\mathrm{max}/\sigma_\mathrm{allow} = 9.375 \cdot 10^6/10\,\mathrm{mm^3} = 937\,500\,\mathrm{mm^3}$.
6. For $h = 2b$ we have $W = b(2b)^2/6 = 2b^3/3$, so $b^3 \ge 1.406 \cdot 10^6\,\mathrm{mm^3}$ and $b \ge 112.04\,\mathrm{mm}$, $h \ge 224.07\,\mathrm{mm}$.
7. Answer: $A = 10.5\,\mathrm{kN}$, $B = 7.5\,\mathrm{kN}$; the critical cross-section is $1.5\,\mathrm{m}$ from $A$, where $M_\mathrm{max} = 9.375\,\mathrm{kN\,m}$; the cross-section must be slightly larger than $112 \times 224\,\mathrm{mm}$ (e.g. $120 \times 240\,\mathrm{mm}$).

### Task 2

State the assumptions of Navier's equation precisely and derive it. Prove that the neutral axis passes through the centroid. Then explain, with justification, whether for the same cross-sectional area a tube (outer diameter $D$, inner $d > 0$) always has a larger section modulus than a solid cylinder.

**Rešitev:**

1. Assumptions: a straight prismatic beam, a homogeneous linearly elastic material (Hooke's law), bending in the plane of symmetry, and cross-sections that remain plane and perpendicular to the bent axis.
2. A fibre at a distance $y$ from the neutral layer with a radius of curvature $\rho$: $\varepsilon = y/\rho$, $\sigma = E y/\rho$.
3. There is no axial force: $\int_A \sigma\,\mathrm{d}A = (E/\rho)\int_A y\,\mathrm{d}A = 0$. The first moment of area of the cross-section about the neutral axis is zero, so the axis passes through the centroid.
4. Equilibrium of moments: $M = \int_A \sigma y\,\mathrm{d}A = (E/\rho)\int_A y^2\,\mathrm{d}A = EI/\rho$, so $E/\rho = M/I$ and $\sigma = My/I$.
5. Tube: $A = \pi(D^2 - d^2)/4$ and $W_\mathrm{tube} = \pi(D^2 - d^2)(D^2 + d^2)/(32D) = A\,(D^2 + d^2)/(8D)$.
6. A solid cylinder with the same area has $d_\mathrm{v}^2 = D^2 - d^2$ and $W_\mathrm{cyl} = \pi d_\mathrm{v}^3/32 = A\,d_\mathrm{v}/8$.
7. Ratio: $W_\mathrm{tube}/W_\mathrm{cyl} = (D^2 + d^2)/(D\,d_\mathrm{v})$. Since $d_\mathrm{v} < D$ and $D^2 + d^2 > D^2$, the ratio is greater than $1$.
8. Answer: yes, for $d > 0$ a tube always has a larger $W$ than a solid cylinder of the same area; for the femur ($D = 30$, $d = 18$, $d_\mathrm{v} = 24\,\mathrm{mm}$) the ratio is $1224/720 = 1.7$.

## Drugače: Kot zgodba

The dentist Maja has to replace a patient's missing molar. She makes a bridge of ceramic on a metal framework that rests on the two neighbouring teeth.

The patient bites on a walnut. A force of $300\,\mathrm{N}$ presses on the middle of the bridge. The two supporting teeth push back, each with $150\,\mathrm{N}$. The bridge does not move, but it bends imperceptibly: the lower side stretches, the upper side shortens. At mid-height there is a thin layer that feels nothing.

Maja knows that ceramic withstands compression well but tension badly. So she pays most attention to the lower side in the middle of the span, where the moment and the tensile stress are greatest. She can enlarge the connecting part between the teeth only a little, because there must be room for the gum. The question is where to add a millimetre: to the width or to the height?

She decides on the height. With a height of $5\,\mathrm{mm}$ instead of $4\,\mathrm{mm}$, $W$ increases by a factor of $(5/4)^2 \approx 1.56$, and the stress falls by approximately a third. One more millimetre of width would give only a factor of $5/4$. The bridge will last for years.

## Drugače: Korak za korakom s številkami

The monitor arm from Example 1 is a solid steel rectangle $30\,\mathrm{mm} \times 10\,\mathrm{mm}$. Is it better placed upright or flat?

1. **Model:** cantilever, force $80\,\mathrm{N}$ at the end, $L = 500\,\mathrm{mm}$.
2. **Variation of $M$:** linear from $0$ under the monitor to $M_\mathrm{max} = 80 \cdot 500\,\mathrm{N\,mm} = 40\,000\,\mathrm{N\,mm}$ at the wall.
3. **Upright cross-section** ($b = 10\,\mathrm{mm}$, $h = 30\,\mathrm{mm}$): $W = \dfrac{10 \cdot 30^2}{6}\,\mathrm{mm^3} = 1500\,\mathrm{mm^3}$.
4. **Stress:** $\sigma_\mathrm{max} = \dfrac{40\,000}{1500}\,\mathrm{MPa} \approx 26.7\,\mathrm{MPa}$.
5. **Flat cross-section** ($b = 30\,\mathrm{mm}$, $h = 10\,\mathrm{mm}$): $W = \dfrac{30 \cdot 10^2}{6}\,\mathrm{mm^3} = 500\,\mathrm{mm^3}$, $\sigma_\mathrm{max} = 80\,\mathrm{MPa}$.
6. **Comparison:** the mass is the same, but the flat cross-section has three times the stress. We install the arm upright.

## Drugače: Uporaba v stroki

- **Pipe bridges in plants.** In a simplified treatment, a pipeline between supports is a beam with a uniform load $q$ (the weight of the pipe, the medium and the insulation). From $M_\mathrm{max} = qL^2/8$, the allowable stress and the allowable deflection we determine the greatest spacing of the supports.
- **Load-bearing structures.** Platforms, landings and the beams of lifting equipment are made of I-sections or box sections, which for the same mass have a much larger $W$ than a solid cross-section; we choose the section from tables of section moduli.
- **Machine shafts.** The shaft of a stirrer or pump is a beam bent by the forces at the rotor and the bearings; we find the critical cross-section from the variation of $M$, and besides bending we also take torsion into account.
- **Bending test.** In a three-point test (e.g. SIST EN ISO 178 for polymers) we calculate the flexural strength from the force at failure, $\sigma = M/W = 3FL/(2bh^2)$.

## Drugače: Bolj natančno

**The deflection curve.** From $M = EI/\rho$ and $1/\rho \approx w''$ for small deflections follows the equation of the deflection curve $EI\,w'' = M$ (for a displacement $w$ upwards). For a simply supported beam with a force $F$ in the middle, integrating twice gives the greatest deflection $FL^3/(48EI)$, and for a cantilever with a force at the end $FL^3/(3EI)$. Buckling is also based on this equation.

**Steiner's theorem (parallel axis theorem).** For an axis parallel to the centroidal axis at a distance $e$ we have $I = I_T + A e^2$. This is how we build up $I$ of an I-section from its flanges and web.

**Rectangle.** $I = \displaystyle\int_{-h/2}^{h/2} y^2\,b\,\mathrm{d}y = \dfrac{b h^3}{12}$, so $W = \dfrac{I}{h/2} = \dfrac{b h^2}{6}$. For a circle the same calculation gives $I = \pi d^4/64$ and $W = \pi d^3/32$.

## Preveri se

? A dentist says that the bending moment in a bridge is greatest in the middle, under the point of the bite. What is the bending moment in a cross-section?
- The force with which the tooth presses on the bridge.
~ This is the external load $F$. The moment also takes into account the lever arms of the forces to the cross-section.
- The sum of all forces perpendicular to the axis on one side of the cross-section.
~ This is the shear force $T$, not the moment.
+ The sum of the moments of all external forces on one side of the cross-section about this cross-section.
- The stress in the outermost fibre of the cross-section.
~ This is $\sigma_\mathrm{max} = M/W$; the moment is its cause, not the same quantity.
> We obtain the bending moment from the equilibrium of a part of the beam: we add up the forces multiplied by their lever arms to the cross-section.

? Four cross-sections have the same area $400\,\mathrm{mm^2}$: an upright rectangle $10 \times 40\,\mathrm{mm}$ ($h = 40$), a square $20 \times 20\,\mathrm{mm}$, a solid circle and a flat rectangle $40 \times 10\,\mathrm{mm}$ ($h = 10$). Rank them from the smallest to the largest stress for the same $M$.
- They all have the same stress because the area is the same.
~ This would be true for $\sigma = F/A$. In bending the decisive quantity is $W$, which depends on the shape.
- Circle, square, upright, flat.
~ The circle is not the best: it has a lot of material close to the neutral axis.
+ Upright, square, circle, flat.
- Flat, square, circle, upright.
~ The width counts only linearly, the height squared. The flat cross-section is the weakest.
> $W$: upright $2667\,\mathrm{mm^3}$, square $1333\,\mathrm{mm^3}$, circle $1128\,\mathrm{mm^3}$, flat $667\,\mathrm{mm^3}$. A larger $W$ means a smaller stress.

? What happens to the greatest stress in a rectangular brace if we double its thickness (the height $h$ in the direction of bending) while the width and the moment stay the same?
- It falls to a half, because the cross-section is twice as large.
~ This is reasoning by $F/A$. In bending $W \propto h^2$.
+ It falls to a quarter.
- It falls to an eighth.
~ $h^3$ appears in the second moment of area $I$, but the stress is $M/W$ with $W = bh^2/6$.
- It stays the same, because the moment does not change.
~ The moment is the same, but $W$ increases, so the stress falls.
> $W = bh^2/6$ becomes four times larger when the height is doubled, so $\sigma_\mathrm{max} = M/W$ is four times smaller.

? A grab rail in a bathroom is a cantilever of length $200\,\mathrm{mm}$ with a rectangular cross-section $b = 20\,\mathrm{mm}$, $h = 10\,\mathrm{mm}$. A force of $100\,\mathrm{N}$ acts on its end. What is the greatest stress?
- $0.5\,\mathrm{MPa}$
~ This is $F/A = 100/200$. In bending the stress is not uniform.
- $30\,\mathrm{MPa}$
~ You swapped $b$ and $h$. The height is in the direction of the force, $h = 10\,\mathrm{mm}$.
+ $60\,\mathrm{MPa}$
- $0.06\,\mathrm{MPa}$
~ You inserted the moment in $\mathrm{N\,m}$ ($20$) but $W$ in $\mathrm{mm^3}$. Convert $M$ to $\mathrm{N\,mm}$.
> $M = 100 \cdot 200 = 20\,000\,\mathrm{N\,mm}$, $W = \dfrac{20 \cdot 10^2}{6} \approx 333\,\mathrm{mm^3}$, $\sigma_\mathrm{max} = \dfrac{20\,000}{333.3} = 60\,\mathrm{MPa}$.

? The crossbeam of a ceiling hoist for patients rests on two supports with a span of $2\,\mathrm{m}$. A patient with a weight of $1000\,\mathrm{N}$ hangs in the middle. What is the greatest bending moment?
- $2000\,\mathrm{N\,m}$
~ $F \cdot L$ holds for a cantilever with a force at the end, not for a beam on two supports.
- $1000\,\mathrm{N\,m}$
~ This is $FL/2$. The reaction is only $F/2$, and its lever arm to the middle is $L/2$.
+ $500\,\mathrm{N\,m}$
> A reaction of $500\,\mathrm{N}$ with a lever arm of $1\,\mathrm{m}$: $M_\mathrm{max} = \dfrac{FL}{4} = \dfrac{1000 \cdot 2}{4}\,\mathrm{N\,m} = 500\,\mathrm{N\,m}$.

:::simboli
\sigma | bending (normal) stress in the cross-section | \sigma = \frac{M\,y}{I} | MPa | in axial loading σ = F/A
\sigma_\mathrm{max} | greatest stress in the outermost fibre | \sigma_\mathrm{max} = \frac{M}{W} | MPa
M | bending moment | M = \int_A \sigma\,y\,\mathrm{d}A | N m | cantilever with a force at the end: M = F·a; often in N mm
M_\mathrm{max} | greatest bending moment in the beam | | N m | force in the middle of a simply supported beam: FL/4
y | distance from the neutral axis | | mm | greatest in the outermost fibre, y = h/2
I | second moment of area of the cross-section | I = \int_A y^2\,\mathrm{d}A | mm^4 | for a rectangle I = bh³/12
W | section modulus of the cross-section | W = \frac{I}{h/2} | mm^3 | for a rectangle W = bh²/6
W_\mathrm{tube} | section modulus of the tube | W_\mathrm{tube} = \frac{\pi (D^4 - d^4)}{32\,D} | mm^3
W_\mathrm{cyl} | section modulus of the solid cylinder | W_\mathrm{cyl} = \frac{\pi d_\mathrm{v}^3}{32} | mm^3
h | height of the cross-section | | mm
b | width of the cross-section | | mm
A | area of the cross-section | | mm^2 | for a tube A = π(D² − d²)/4
E | elastic (Young's) modulus of the material | | MPa
\rho | radius of curvature of the bent neutral axis | \rho = \frac{E I}{M} | mm
T | shear force in the cross-section | | N | for a cantilever with a force at the end T = F
F | external force (load) on the beam | | N
a | distance from the free end to the cross-section | | mm | lever arm of the force F
L | length (span) of the beam | | mm
D | outer diameter of the tube | | mm
d | inner diameter of the tube | | mm | for a solid circle, its diameter
d_\mathrm{v} | diameter of the solid cylinder | d_\mathrm{v}^2 = D^2 - d^2 | mm | a cylinder with the same cross-sectional area as the tube
d_2 | diameter of the solid cylinder with the same W as the tube | d_2 = \sqrt[3]{\frac{32\,W_\mathrm{tube}}{\pi}} | mm
x | position of the cross-section along the beam | | m
q | continuously distributed transverse load (force per unit length) | q = -\frac{\mathrm{d}T}{\mathrm{d}x} | N/m | uniform: M_max = qL²/8
\sigma_\mathrm{allow} | allowable stress | | MPa | condition σ_max ≤ σ_allow
:::
