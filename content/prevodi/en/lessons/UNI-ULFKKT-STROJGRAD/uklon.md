---
izvirnik: 64a4ec13d38f
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Leonhard Euler also wrote about music: in a book on music theory he used numbers to describe why some notes sound harmonious together. When Daniel Bernoulli encouraged him to investigate the bending of elastic strips, he came across a question that builders at the time were not yet asking: at what force does a thin compressed bar suddenly bow out sideways?

He published the answer in 1744, in an appendix on elastic curves. For a long time it remained more of a mathematical curiosity. Stone columns and thick wooden beams were crushed before they would bow out. When people began to build slender structures of iron and steel in the 19th century, Euler's force became a question of safety. The bridge over the St Lawrence River near Quebec collapsed during construction in 1907 because a compressed lower chord of the truss buckled.

You face the same question with every compressed bar: the prop of a piano lid, a loudspeaker stand on stage, the leg of an orchestra platform.

## Razlaga

**A tempting but wrong idea.** From axial loading you know how to calculate the stress $\sigma = F/A$. So it seems logical that a compressed bar holds until $\sigma$ reaches the yield strength $\sigma_T$.

Let us test this on a steel bar with a diameter of $10\,\mathrm{mm}$ and a length of $1\,\mathrm{m}$. The cross-section is $A = 78.54\,\mathrm{mm^2}$, so at $\sigma_T = 235\,\mathrm{MPa}$ the bar would carry approximately $18.5\,\mathrm{kN}$. In reality it bows out at just under a kilonewton, almost twenty times less. When you press it against the floor with your palm, it bends into an arc. The material is still nowhere near yielding.

**What really happens.** No bar is perfectly straight and no force acts exactly along the axis. When the bar bends slightly by a deflection $w$, the axial force $F$ has a lever arm $w$ and causes a bending moment $F \cdot w$. This moment bends the bar further. The bending stiffness $EI$ resists and pushes it back.

- With a small force the stiffness wins: the bar straightens.
- With a large force the moment wins: the deflection grows and the bar bows out.

The boundary between the two cases is called the **critical (buckling) force** $F_{kr}$. The phenomenon in which a compressed bar bows out sideways is **buckling**. It is governed by stiffness, not strength.

**Definition.** The straight position of a compressed bar is an equilibrium position at every force. The **critical force** $F_{kr}$ is the smallest axial compressive force at which the bar has, besides the straight position, a neighbouring curved equilibrium position (neutral equilibrium, a bifurcation of the equilibrium positions). For $F < F_{kr}$ the straight position is stable, for $F > F_{kr}$ it is unstable.

**Euler's theorem.** Let the bar be perfectly straight, made of a homogeneous linearly elastic material with modulus $E$, with a constant cross-section whose smallest second moment of area is $I$, and with length $L$. Let it be pinned at both ends (the ends can rotate but cannot move sideways), let the force $F$ act exactly along the axis, and let the deflections be small. Then the bar has a curved equilibrium position exactly at the forces $F_n = n^2 \pi^2 E I/L^2$, $n = 1, 2, \dots$, and the critical force is

$$F_{kr} = \frac{\pi^2 E I}{L^2}.$$

*Derivation.* In a curved position with a small deflection $w(x)$, the force $F$ has a lever arm $w$ at the cross-section $x$, so the bending moment is $M = -F w$. The equation of the deflection curve $EI\,w'' = M$ gives $w'' + k^2 w = 0$ with $k^2 = F/(EI)$ and the general solution $w = A \sin kx + B \cos kx$. From $w(0) = 0$ it follows that $B = 0$, and from $w(L) = 0$ that $A \sin kL = 0$. A curved position means $A \neq 0$, so $\sin kL = 0$ and $kL = n\pi$. From $k^2 = F/(EI)$ we get $F_n = n^2\pi^2 EI/L^2$; the smallest is at $n = 1$. The amplitude $A$ remains undetermined: the linear theory tells us at what force the bar bows out, but not by how much.

Here $E$ is the modulus of elasticity, $I$ the smallest second moment of area of the cross-section (from the bending of beams: for a solid circle $I = \pi d^4/64$) and $L$ the length of the bar.

For our steel bar ($E = 200\,\mathrm{GPa}$): $I = 490.87\,\mathrm{mm^4}$ and $F_{kr} \approx 969\,\mathrm{N}$. This is the “just under a kilonewton” from before.

:::premisli
You make the bar twice as long, and everything else stays the same. What is the new critical force? Predict it before you calculate.
---
A quarter of the previous one. $L$ is squared in the denominator of the formula, so a bar twice as long carries $2^2 = 4$ times less, not half as much.
:::

**Supports change the length.** With other supports the bar bows out into a different shape. Instead of $L$ we insert the **effective length** $L_u = \beta L$. This is the length of one “arc” of the buckled shape between the points of inflection (where the curvature reverses).

| Supports | Buckled shape | $\beta$ | $F_{kr}$ relative to pinned |
|---|---|---|---|
| cantilever: fixed at the bottom, free at the top | a quarter of a sine wave, the top moves sideways | $2$ | $\tfrac14$ |
| both ends pinned | one arc | $1$ | $1$ |
| fixed at the bottom, pinned at the top | an arc that starts straight at the fixed end | $\approx 0.7$ | $\approx 2$ |
| both ends fixed | an arc with points of inflection at the quarter points | $0.5$ | $4$ |

The general form is

$$F_{kr} = \frac{\pi^2 E I}{L_u^2}, \qquad L_u = \beta L.$$

*Derivation for the cantilever.* Let the axis $x$ run upwards from the fixed end, and let the top be deflected by $\delta$. At the cross-section $x$ the force has a lever arm $\delta - w$, so $EI\,w'' = F(\delta - w)$ or $w'' + k^2 w = k^2 \delta$. The solution that satisfies the conditions at the fixed end, $w(0) = 0$ and $w'(0) = 0$, is $w = \delta(1 - \cos kx)$. The condition $w(L) = \delta$ gives $\cos kL = 0$, whose smallest solution is $kL = \pi/2$. Therefore $F_{kr} = \pi^2 EI/(4L^2) = \pi^2 EI/(2L)^2$ and $\beta = 2$.

**Which axis.** A bar always bows out where it is weakest. For a rectangular cross-section $b \times h$ with $h < b$, the decisive value is $I = b h^3/12$, with the shorter side cubed. If the supports differ in the two planes (e.g. a crossbar prevents buckling in one direction only), we calculate $F_{kr}$ for each direction separately, with the corresponding $I$ and $L_u$; the smaller one is decisive.

:::premisli
You squeeze a Plexiglas ruler, $30 \times 3\,\mathrm{mm}$, between your palms. Why does it always bow out across its flat side, and how many times smaller is the critical force in this direction than across the edge? Make an estimate before you read on.
---
Because the second moment of area about the axis parallel to the wide side is much smaller: the thickness appears cubed. For the $30 \times 3\,\mathrm{mm}$ ruler the ratio is $(30/3)^2 = 100$. Buckling chooses the smaller $I$ and with it the smaller critical force.
:::

**When Euler's formula holds.** The formula assumes that the material is elastic throughout. The critical stress is $\sigma_{kr} = F_{kr}/A = \pi^2 E/\lambda^2$, where $\lambda = L_u/i$ is the **slenderness ratio** and $i = \sqrt{I/A}$ the radius of gyration (for a solid circle $i = d/4$).

*Derivation.* $\sigma_{kr} = \dfrac{\pi^2 E I}{A L_u^2} = \dfrac{\pi^2 E\, i^2}{L_u^2} = \dfrac{\pi^2 E}{\lambda^2}$. Euler's formula holds if $\sigma_{kr} \le \sigma_P$ (the proportional limit), that is, for $\lambda \ge \lambda_P = \pi\sqrt{E/\sigma_P}$ (the **limiting slenderness ratio**).

For steel ($E = 200\,\mathrm{GPa}$, proportional limit about $200\,\mathrm{MPa}$) we have $\lambda_P = \pi\sqrt{1000} \approx 99.3$, so Euler's formula is reliable for approximately $\lambda \gtrsim 100$. Our bar has $\lambda = 1000/2.5 = 400$, so it is very slender. For short, thick bars the compressive strength is decisive and Euler's formula would predict too high a force; there we use Tetmajer's equation or the buckling curves of Eurocode 3.

## Rešeni primeri

### Example 1: the prop of a piano lid

The lid of a concert piano is held up by a wooden rod with a circular cross-section. It is pinned at both ends (resting in small sockets). The diameter is $15\,\mathrm{mm}$, the length $700\,\mathrm{mm}$, and the modulus of the wood along the grain $11\,\mathrm{GPa}$. The lid compresses the rod with a force of $180\,\mathrm{N}$. What is the critical force, and what is the safety factor against buckling?

**Podatki:** $d = 15\,\mathrm{mm}$, $L = 700\,\mathrm{mm}$, $E = 11\,000\,\mathrm{MPa}$, both ends pinned ($\beta = 1$), $F = 180\,\mathrm{N}$
**Iščemo:** $F_{kr}$ and the safety factor $n = F_{kr}/F$

:::formula
$I = \dfrac{\pi d^4}{64}$, $\quad F_{kr} = \dfrac{\pi^2 E I}{L^2}$, $\quad n = \dfrac{F_{kr}}{F}$
:::

**Rešitev:**

1. Second moment of area: $I = \dfrac{\pi \cdot 15^4}{64}\,\mathrm{mm^4} \approx 2485\,\mathrm{mm^4}$.
2. Pinned ends mean $L_u = L = 700\,\mathrm{mm}$, so $L^2 = 490\,000\,\mathrm{mm^2}$.
3. Numerator: $\pi^2 \cdot 11\,000\,\mathrm{MPa} \cdot 2485\,\mathrm{mm^4} \approx 2.698 \cdot 10^8\,\mathrm{N\,mm^2}$ (MPa times mm² is N).
4. $F_{kr} \approx \dfrac{2.698 \cdot 10^8}{490\,000}\,\mathrm{N} \approx 551\,\mathrm{N}$.
5. Safety factor: $n \approx 551/180 \approx 3.1$.
6. Answer: the rod buckles at approximately $551\,\mathrm{N}$; the safety factor against buckling is about $3$.

### Example 2: a loudspeaker stand

A loudspeaker with a mass of $25\,\mathrm{kg}$ stands on an aluminium tube that is firmly fixed in the stand at the bottom and free at the top (the loudspeaker can move sideways). The tube has an outer diameter of $35\,\mathrm{mm}$, an inner diameter of $29\,\mathrm{mm}$ and a length of $1.5\,\mathrm{m}$, $E = 70\,\mathrm{GPa}$. Is the tube safe?

**Podatki:** $D = 35\,\mathrm{mm}$, $d = 29\,\mathrm{mm}$, $L = 1500\,\mathrm{mm}$, $E = 70\,000\,\mathrm{MPa}$, cantilever ($\beta = 2$), $m = 25\,\mathrm{kg}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** $F_{kr}$ and a comparison with the weight of the loudspeaker

:::formula
$I = \dfrac{\pi (D^4 - d^4)}{64}$, $\quad L_u = 2L$, $\quad F_{kr} = \dfrac{\pi^2 E I}{L_u^2}$
:::

**Rešitev:**

1. $D^4 - d^4 = 1\,500\,625 - 707\,281 = 793\,344\,\mathrm{mm^4}$.
2. $I = \pi \cdot 793\,344/64\,\mathrm{mm^4} \approx 38\,943\,\mathrm{mm^4}$.
3. A cantilever buckles like half of a pinned bar of twice the length, so $L_u = 2 \cdot 1500 = 3000\,\mathrm{mm}$.
4. $F_{kr} = \dfrac{\pi^2 \cdot 70\,000 \cdot 38\,943}{3000^2}\,\mathrm{N} \approx 2989\,\mathrm{N}$.
5. Weight of the loudspeaker: $25 \cdot 9.81 = 245.25\,\mathrm{N}$, safety factor $n \approx 2989/245 \approx 12$.
6. Answer: the tube is safe against buckling (critical force about $3\,\mathrm{kN}$). If we forgot $\beta = 2$, we would get four times too much, approximately $12\,\mathrm{kN}$.

### Example 3 (harder): the leg of an orchestra platform

A steel leg of an orchestra platform is pinned at both ends, is $800\,\mathrm{mm}$ long and carries $12\,\mathrm{kN}$. We require a safety factor of $3$ against buckling. (a) What diameter of solid round bar do we need? (b) We want to make the leg from a tube with a diameter ratio of $d/D = 0.75$. What is the smallest outer diameter, and how much material do we save? (c) Does Euler's formula hold in both cases if the proportional limit is $200\,\mathrm{MPa}$?

**Podatki:** $L = 800\,\mathrm{mm}$, $\beta = 1$, $F = 12\,000\,\mathrm{N}$, $n = 3$, $E = 200\,000\,\mathrm{MPa}$, $d/D = 0.75$, $\sigma_P = 200\,\mathrm{MPa}$
**Iščemo:** the smallest diameter of the solid bar $d_p$, the smallest $D$ of the tube, the ratio of the areas, the slenderness ratios $\lambda$

:::formula
$F_{kr} = n F$, $\quad I_{\text{req}} = \dfrac{F_{kr} L^2}{\pi^2 E}$, $\quad d_p = \sqrt[4]{\dfrac{64\, I_{\text{req}}}{\pi}}$

tube: $I = \dfrac{\pi D^4 (1 - 0.75^4)}{64}$, $\quad i = \dfrac{\sqrt{D^2 + d^2}}{4}$, $\quad \lambda = \dfrac{L_u}{i}$, $\quad \lambda_P = \pi\sqrt{\dfrac{E}{\sigma_P}}$
:::

**Rešitev:**

1. Required critical force: $F_{kr} = 3 \cdot 12\,000 = 36\,000\,\mathrm{N}$.
2. We rearrange Euler's formula for $I$: $I_{\text{req}} = \dfrac{36\,000 \cdot 800^2}{\pi^2 \cdot 200\,000}\,\mathrm{mm^4} \approx 11\,672\,\mathrm{mm^4}$. This requirement applies to both cross-sections, because $L_u$ and $E$ are the same.
3. Solid bar, from $I = \pi d^4/64$: $d_p = \sqrt[4]{64 \cdot 11\,672/\pi}\,\mathrm{mm} \approx 22.1\,\mathrm{mm}$. (A standard $24\,\mathrm{mm}$ bar would have $I \approx 16\,286\,\mathrm{mm^4}$ and $F_{kr} \approx 50.2\,\mathrm{kN}$.)
4. The tube needs the same $I$: $D^4 (1 - 0.75^4) = d_p^4$. Since $1 - 0.75^4 \approx 0.6836$, we get $D = d_p/\sqrt[4]{0.6836} \approx 22.08/0.9093\,\mathrm{mm} \approx 24.3\,\mathrm{mm}$ ($24.29\,\mathrm{mm}$ with unrounded intermediate values) and $d \approx 18.2\,\mathrm{mm}$. We obtain the same $I$ with a slightly larger outer diameter, because the material is far from the axis.
5. Areas: solid $A = \pi \cdot 22.08^2/4\,\mathrm{mm^2} \approx 383\,\mathrm{mm^2}$, tube $A = \pi \cdot 24.29^2 \cdot (1 - 0.75^2)/4\,\mathrm{mm^2} \approx 203\,\mathrm{mm^2}$. Ratio $\approx 0.53$: the tube uses about $47\,\%$ less steel.
6. Limiting slenderness ratio: $\lambda_P = \pi\sqrt{200\,000/200} \approx 99.3$.
7. Solid bar: $i = 22.08/4 \approx 5.52\,\mathrm{mm}$, $\lambda \approx 800/5.52 \approx 145 > 99.3$. Tube: $i = 24.29 \cdot \sqrt{1 + 0.75^2}/4 \approx 7.59\,\mathrm{mm}$, $\lambda \approx 105 > 99.3$. Euler's formula holds in both cases, for the tube already close to the limit.
8. Answer: the solid bar needs a diameter of at least $22.1\,\mathrm{mm}$, the tube an outer diameter of at least $24.3\,\mathrm{mm}$ (inner $18.2\,\mathrm{mm}$), which saves almost half the material; Euler's formula is justified in both cases.

### Example 4: your turn (a cello endpin)

The steel endpin of a cello is fixed in the instrument and rests on the floor in a holder in which it can rotate. The diameter is $8\,\mathrm{mm}$ and the extended length $350\,\mathrm{mm}$. The instrument and the player compress it with a force of about $150\,\mathrm{N}$.

**Podatki:** $d = 8\,\mathrm{mm}$, $L = 350\,\mathrm{mm}$, fixed and pinned ($\beta \approx 0.7$), $E = 200\,000\,\mathrm{MPa}$, $F = 150\,\mathrm{N}$
**Iščemo:** $F_{kr}$ and the safety factor

:::formula
$I = \dfrac{\pi d^4}{64}$, $\quad L_u = \beta L$, $\quad F_{kr} = \dfrac{\pi^2 E I}{L_u^2}$
:::

**Rešitev:**

1. $I = \pi \cdot 8^4/64\,\mathrm{mm^4} \approx 201.06\,\mathrm{mm^4}$.
2. $L_u = 0.7 \cdot 350 = 245\,\mathrm{mm}$.
3. Calculate $F_{kr}$ and the safety factor yourself, then check:

:::premisli
What is $F_{kr}$ and what is the safety factor?
---
$F_{kr} = \dfrac{\pi^2 \cdot 200\,000 \cdot 201.06}{245^2}\,\mathrm{N} \approx 6612\,\mathrm{N}$, safety factor $\approx 6612/150 \approx 44$. The endpin is short, so buckling is a long way off. The slenderness ratio is $\lambda = 245/2 \approx 123$, so Euler's formula holds.
:::

## Pogoste napake

- **You calculate only $\sigma = F/A$.** The idea “as long as the stress is below the yield strength, everything is fine” fails for a slender bar: it buckles at a force twenty times smaller. For every compressed bar, check buckling too.
- **$L$ instead of $L_u$.** For a cantilever $L_u = 2L$, and the critical force is four times smaller than for a pinned bar. First identify the supports, then $\beta$.
- **The polar $J$ instead of $I$.** You remember $J = \pi d^4/32$ from torsion and insert it. Since $J = 2I$, you get twice the correct critical force. Buckling is bending, so $I = \pi d^4/64$.
- **The larger $I$ for a rectangle.** A bar chooses the weaker axis. Always take the smaller second moment of area.
- **“Stronger steel helps.”** All steels have $E \approx 200\,\mathrm{GPa}$. For a slender bar, a more expensive steel with a higher yield strength does not increase $F_{kr}$. What helps is a larger $I$ (a thicker or hollow bar) or a shorter $L_u$.

## Povzetek

- Buckling: a slender compressed bar bows out sideways at a force that can be much smaller than the yield force. It is governed by the bending stiffness $EI$, not the strength.
- Euler's critical force: $F_{kr} = \pi^2 E I / L_u^2$, $L_u = \beta L$.
- $\beta$: cantilever $2$, pinned–pinned $1$, fixed–pinned $\approx 0.7$, fixed–fixed $0.5$.
- $I$ is the smallest second moment of area for bending ($\pi d^4/64$, not the polar $J$).
- $F_{kr} \propto 1/L_u^2$ and $\propto d^4$: twice the length gives a quarter of the force, twice the diameter $16$ times the force.
- Euler's formula holds in the elastic region; for steel, for a slenderness ratio $\lambda = L_u/i \gtrsim 100$, $i = \sqrt{I/A}$.
- Calculate in $\mathrm{N}$, $\mathrm{mm}$, $\mathrm{MPa}$.

## Za izpit

You must be able to state:

- the definition of the critical force as the smallest force at which a neighbouring curved equilibrium position exists, and the difference between buckling and failure in compression;
- Euler's theorem with all its assumptions (straight bar, linearly elastic homogeneous material, constant cross-section, force along the axis, small deflections, supports) and the derivation for a pinned bar from $EI\,w'' = -Fw$;
- the effective length for Euler's four cases and the derivation of $\beta = 2$ for a cantilever;
- why the smallest second moment of area of the cross-section counts, and how to check both directions when the supports differ in the two planes;
- the slenderness ratio, the radius of gyration, the derivation of $\sigma_{kr} = \pi^2 E/\lambda^2$ and of the limiting slenderness ratio $\lambda_P = \pi\sqrt{E/\sigma_P}$, and when Euler's formula does not hold.

### Problem 1

A vertical wooden strut in a stage structure is $3\,\mathrm{m}$ long, has a rectangular cross-section $b \times h$ and is pinned at both ends. Bending about the weak axis (buckling in the direction of side $b$) is additionally prevented by a horizontal crossbar at mid-height, but bending about the strong axis is not. The strut carries $10\,\mathrm{kN}$, the required safety factor against buckling is $3$, and the modulus of the wood is $E = 11\,000\,\mathrm{MPa}$. (a) At what ratio $h/b$ is the cross-section equally safe in both directions? (b) What are the smallest $b$ and $h$ at this ratio? (c) Does Euler's formula hold if the limiting slenderness ratio for wood is about $100$? (d) What is the safety factor if we take a $45 \times 90\,\mathrm{mm}$ timber?

**Rešitev:**

1. Strong axis: $I = b h^3/12$, $L_u = L = 3000\,\mathrm{mm}$. Weak axis: $I = h b^3/12$, and the crossbar halves the effective length, $L_u = L/2 = 1500\,\mathrm{mm}$.
2. Equal safety means equal critical forces, which gives the equation $\dfrac{b h^3}{12 L^2} = \dfrac{h b^3}{12 (L/2)^2}$, that is, $h^2 = 4 b^2$ and $h = 2b$.
3. Required critical force: $F_{kr} = 3 \cdot 10\,000 = 30\,000\,\mathrm{N}$.
4. For $h = 2b$ we have $I = b (2b)^3/12 = 2b^4/3$. From $F_{kr} = \pi^2 E I/L^2$: $b^4 = \dfrac{3 F_{kr} L^2}{2 \pi^2 E} = \dfrac{3 \cdot 30\,000 \cdot 3000^2}{2 \pi^2 \cdot 11\,000}\,\mathrm{mm^4} \approx 3.73 \cdot 10^6\,\mathrm{mm^4}$.
5. $b \approx 43.9\,\mathrm{mm}$ and $h \approx 87.9\,\mathrm{mm}$.
6. Slenderness ratio about the strong axis: $i = h/\sqrt{12} \approx 25.4\,\mathrm{mm}$, $\lambda = 3000/25.4 \approx 118$. About the weak axis: $i = b/\sqrt{12}$, $L_u = 1500\,\mathrm{mm}$, which gives the same slenderness ratio $\approx 118$. Since $118 > 100$, Euler's formula holds.
7. The $45 \times 90\,\mathrm{mm}$ timber: in both directions $F_{kr} = \dfrac{\pi^2 \cdot 11\,000 \cdot 45 \cdot 90^3}{12 \cdot 3000^2}\,\mathrm{N} \approx 32.98\,\mathrm{kN}$, safety factor $\approx 32.98/10 \approx 3.3$.
8. Answer: the optimum ratio is $h/b = 2$; we need at least $b \approx 44\,\mathrm{mm}$ and $h \approx 88\,\mathrm{mm}$; a slenderness ratio of $118$ allows Euler's formula; the $45 \times 90\,\mathrm{mm}$ timber has a safety factor of about $3.3$.

### Problem 2

State the assumptions of Euler's theorem precisely. Derive the critical force of a cantilever (a bar fixed at the bottom and free at the top) and justify why $\beta = 2$. Derive the limiting slenderness ratio $\lambda_P$. Explain, with justification, whether Euler's formula holds for a steel cantilever with a diameter of $30\,\mathrm{mm}$ and a length of $600\,\mathrm{mm}$ ($E = 200\,\mathrm{GPa}$, $\sigma_P = 200\,\mathrm{MPa}$), and calculate its critical force.

**Rešitev:**

1. Assumptions: a perfectly straight bar with a constant cross-section, a homogeneous linearly elastic material, a compressive force exactly along the axis, small deflections ($EI\,w'' = M$ holds), and a stress below the proportional limit until buckling.
2. Cantilever: axis $x$ from the fixed end, the top is deflected by $\delta$. The moment at the cross-section $x$ is $F(\delta - w)$, so $w'' + k^2 w = k^2\delta$, $k^2 = F/(EI)$.
3. The general solution is $w = A \sin kx + B \cos kx + \delta$. From $w'(0) = 0$ it follows that $A = 0$, and from $w(0) = 0$ that $B = -\delta$, so $w = \delta(1 - \cos kx)$.
4. At the top $w(L) = \delta$ gives $\delta \cos kL = 0$. For $\delta \neq 0$ we have $\cos kL = 0$, with smallest solution $kL = \pi/2$.
5. $F_{kr} = k^2 EI = \dfrac{\pi^2 EI}{4L^2} = \dfrac{\pi^2 EI}{(2L)^2}$, so $L_u = 2L$ and $\beta = 2$. The shape is a quarter of a sine wave, half the arc of a pinned bar of length $2L$.
6. Limiting slenderness ratio: $\sigma_{kr} = F_{kr}/A = \pi^2 E i^2/L_u^2 = \pi^2 E/\lambda^2$. The condition $\sigma_{kr} \le \sigma_P$ gives $\lambda \ge \lambda_P = \pi\sqrt{E/\sigma_P} = \pi\sqrt{1000} \approx 99.3$.
7. Cantilever: $L_u = 1200\,\mathrm{mm}$, $i = 30/4 = 7.5\,\mathrm{mm}$, $\lambda = 1200/7.5 = 160 > 99.3$, so Euler's formula holds.
8. $I = \pi \cdot 30^4/64\,\mathrm{mm^4} \approx 39\,761\,\mathrm{mm^4}$, $F_{kr} = \dfrac{\pi^2 \cdot 200\,000 \cdot 39\,761}{1200^2}\,\mathrm{N} \approx 54.5\,\mathrm{kN}$.
9. Answer: the cantilever has $\beta = 2$; Euler's formula holds for it ($\lambda = 160$), and the critical force is approximately $54.5\,\mathrm{kN}$.

## Drugače: Kot zgodba

A drummer is waiting for a concert to start and leans on the floor with one drumstick. The stick is short and thick and does not budge. Then he takes the long thin beater of a triangle and leans on it in the same way. The beater bends into an arc, even though it is made of steel.

What has changed? Not the material. The beater is longer and thinner. With every small sideways deflection, the force of his hand gains a lever arm and bends the beater further. A short stick resists this, a thin beater does not.

The drummer now also holds the beater in the middle with his other hand, so that it cannot move sideways. It now has to bow out in two shorter arcs. Each arc is half as long, so it withstands four times as much. This is how the cross-braces in tall stage towers work.

## Drugače: Korak za korakom s številkami

The procedure for every compressed bar:

1. **Supports → $\beta$.** Fixed at the bottom and free at the top: $2$. Both ends pinned: $1$. Fixed and pinned: $0.7$. Both ends fixed: $0.5$.
2. **$L_u = \beta L$** in millimetres.
3. **$I$ for the weaker axis** in $\mathrm{mm^4}$: circle $\pi d^4/64$, tube $\pi(D^4-d^4)/64$, rectangle $b h^3/12$ with the shorter side $h$.
4. **$F_{kr} = \pi^2 E I/L_u^2$**: with $E$ in MPa you get newtons.
5. **Safety factor** $n = F_{kr}/F$; we usually require $n = 2$ to $5$.
6. **Slenderness check** $\lambda = L_u/i$. If for steel it is below approximately $100$, Euler's formula overestimates the load-bearing capacity.

An example with numbers: a steel bar $d = 20\,\mathrm{mm}$, $L = 2\,\mathrm{m}$, both ends pinned. $I \approx 7854\,\mathrm{mm^4}$, $L_u = 2000\,\mathrm{mm}$, $F_{kr} \approx 3876\,\mathrm{N}$, $\lambda = 2000/5 = 400$.

## Drugače: Uporaba v stroki

- **Hydraulic and pneumatic cylinders.** At full extension the piston rod is a slender compressed bar; depending on how the cylinder is mounted (fixed, pinned) we choose $\beta$ and check for buckling. For each piston rod diameter, manufacturers therefore specify the greatest stroke at a given force.
- **Steel structures.** The columns of platforms and pipe bridges and the compression members of trusses are sized according to SIST EN 1993-1-1 (Eurocode 3) with buckling curves that take initial imperfections and residual stresses into account.
- **Legs of vessels and tanks.** An upright vessel on legs loads each leg with part of the weight of the full vessel; we check the leg for buckling as a bar with the appropriate supports, often with cross-bracing that shortens the effective length.
- **Screw spindles.** The threaded spindles of presses and jacks are checked for buckling at the greatest extension, when the free part is longest.

## Drugače: Bolj natančno

**Higher modes.** The solutions $kL = n\pi$ from the Explanation with $n \ge 2$ give the forces $F_n = n^2 F_{kr}$ and shapes with $n$ arcs. The bar reaches them only if we prevent the lower modes: a crossbar in the middle rules out the shape $n = 1$, so the load-bearing capacity is $F_2 = 4F_{kr}$.

**An imperfect bar.** A real bar has an initial curvature. If its initial shape is $w_0 \sin(\pi x/L)$, the solution of the equation $EI\,\bigl(w - w_0 \sin(\pi x/L)\bigr)'' = -Fw$ has the form $w = \dfrac{w_0}{1 - F/F_{kr}} \sin(\pi x/L)$. The deflection grows even below the critical force and increases without limit as $F \to F_{kr}$. This is why the standards require a safety margin and take imperfections into account with buckling curves.

A connection with sound: for a pinned bar under a compressive force $F$, the fundamental natural frequency of bending vibration satisfies $f^2 = f_0^2 (1 - F/F_{kr})$. As the force approaches the critical value, the pitch of the bar falls towards zero. This is the basis of a test that estimates the critical force from a frequency measurement without destroying the bar.

## Preveri se

? Which change does **not** increase the critical force of a slender steel bar?
- A shorter bar.
~ A shorter $L_u$ greatly increases $F_{kr}$, since $L_u$ is squared in the denominator.
- A thicker bar.
~ A larger diameter increases $I \propto d^4$, and therefore $F_{kr}$ too.
+ Steel with a higher yield strength.
- Fixing both ends instead of pinning them.
~ Fixing the ends reduces $\beta$ from $1$ to $0.5$ and makes $F_{kr}$ four times larger.
> Euler's formula contains only $E$, which is approximately the same for all steels. The yield strength does not save a slender bar.

? A steel bar, $d = 20\,\mathrm{mm}$, $L = 2\,\mathrm{m}$, both ends pinned. What is the critical force?
- $73.8\,\mathrm{kN}$
~ This is the yield force $\sigma_T A$ at $235\,\mathrm{MPa}$. A slender bar buckles before that.
- $7.75\,\mathrm{kN}$
~ You inserted the polar $J = \pi d^4/32$. Buckling is bending, so $I = \pi d^4/64$ is needed.
+ $3.88\,\mathrm{kN}$
- $0.97\,\mathrm{kN}$
~ You used $L_u = 2L$, which applies to a cantilever. For two pinned ends $\beta = 1$.
> $I = \pi \cdot 20^4/64 \approx 7854\,\mathrm{mm^4}$, $F_{kr} = \pi^2 \cdot 200\,000 \cdot 7854/2000^2 \approx 3876\,\mathrm{N}$.

? You double the diameter of a round bar but leave the length and the supports as they are. What happens to the critical force?
- It doubles.
~ The force is not proportional to the diameter but to $I \propto d^4$.
- It becomes four times larger.
~ It is the cross-section $A \propto d^2$ that becomes four times larger. Buckling, however, is determined by $I$.
+ It becomes sixteen times larger.
> $I = \pi d^4/64$, so $2^4 = 16$. This is why thickness is so effective against buckling.

? A classmate checks a cantilever stand ($L = 1\,\mathrm{m}$, fixed at the bottom, free at the top) in four steps. Where did she go wrong? (1) $I = \pi d^4/64$; (2) $L_u = 0.5 \cdot 1000\,\mathrm{mm}$, because one end is fixed; (3) $F_{kr} = \pi^2 E I/L_u^2$; (4) $n = F_{kr}/F$.
- Step (1)
~ For a solid circle $I = \pi d^4/64$ is correct.
+ Step (2)
- Step (3)
~ This is the correct general form of Euler's formula with the effective length.
- Step (4)
~ The safety factor is indeed the ratio of the critical to the actual force.
> A cantilever has $\beta = 2$, so $L_u = 2000\,\mathrm{mm}$. With $0.5$ you would get a force $16$ times too large, which is very dangerous.

? A tall stage lighting tower has thin vertical tubes. An engineer adds horizontal crossbars at mid-height. Why?
- So that the tubes can withstand a larger tensile force.
~ Under the weight of the lights the vertical tubes are compressed, not stretched. The crossbars do not change this.
- To reduce the stress $F/A$ in the tubes.
~ The crossbars change neither the cross-section of the tubes nor the force in them, so $F/A$ stays the same.
+ To halve the effective length of the tubes and make the critical force approximately four times larger.
> A crossbar prevents sideways movement in the middle, so the tube can bow out only in two shorter arcs. $F_{kr} \propto 1/L_u^2$.

:::simboli
F_{kr} | critical (buckling) force | F_{kr} = \frac{\pi^2 E I}{L_u^2} | N | for a pinned bar the effective length is equal to L
E | modulus of elasticity | | Pa | steel ≈ 200 GPa
I | smallest second moment of area of the cross-section | | m^4 | solid circle πd⁴/64, tube π(D⁴ − d⁴)/64
L | length of the bar | | m |
L_u | effective length | L_u = \beta L | m |
\beta | effective length factor | | – | pinned 1, cantilever 2
w | lateral deflection (bowing) of the bar | | m |
k | parameter of the buckling equation | k^2 = \frac{F}{EI} | 1/m |
F | axial compressive force | | N |
d | diameter of the bar (for a tube, the inner diameter) | | m |
n | safety factor against buckling | n = \dfrac{F_{kr}}{F} | – | in Euler's theorem also the number of arcs of the buckled shape (n = 1, 2, …)
D | outer diameter of the tube | | m |
I_{\text{req}} | required second moment of area | I_{\text{req}} = \dfrac{F_{kr} L^2}{\pi^2 E} | m^4 |
\lambda | slenderness ratio of the bar | \lambda = \dfrac{L_u}{i} | – | for steel, Euler's formula holds for λ ≳ 100
i | radius of gyration of the cross-section | i = \sqrt{\frac{I}{A}} | m | for a solid circle i = d/4
A | cross-sectional area | | m^2 | in the derivation also the constant in the solution w = A sin kx + B cos kx
\sigma_{kr} | critical stress | \sigma_{kr} = \frac{\pi^2 E}{\lambda^2} | Pa |
\sigma_P | proportional limit | | Pa | steel ≈ 200 MPa
\lambda_P | limiting slenderness ratio | \lambda_P = \pi\sqrt{\frac{E}{\sigma_P}} | – | steel ≈ 99
\delta | deflection of the free end of the cantilever | | m |
w_0 | initial curvature of the bar | | m |
:::
