---
izvirnik: e95a7625851e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A pot rack hangs above a kitchen counter on four steel rods. Each is $0.8\,\mathrm{m}$ long and has a diameter of $5\,\mathrm{mm}$. You hang pots on it, $16\,\mathrm{kg}$ in total. In the same kitchen you put a steel shelf, $450\,\mathrm{mm}$ wide, into the oven and heat the oven from $20\,^\circ\mathrm{C}$ to $220\,^\circ\mathrm{C}$.

What extends the steel more: $16\,\mathrm{kg}$ of pots or a hot oven?

The answer is surprising. Each rod of the rack carries approximately $39\,\mathrm{N}$ and extends by barely $0.008\,\mathrm{mm}$. The shelf in the oven extends by a whole millimetre, more than a hundred times as much. If the shelf is fixed between rigid walls and cannot expand, a large **thermal stress** arises in it.

Both phenomena belong to **axial loading**: the force acts along the axis of the bar, and the bar extends or shortens uniformly. This is the basis for calculating bolts, ropes, columns, pipes and rails.

## Razlaga

**From experiment to rule.** From the previous topic you know the stress $\sigma = F/A$, the strain $\varepsilon = \Delta L / L$ and Hooke's law $\sigma = E\varepsilon$. Now we apply them to a whole bar. But first an experiment: we load rods for the rack and measure the extension $\Delta L$. The reference rod a is steel, $F = 1000\,\mathrm{N}$, $L = 1\,\mathrm{m}$, $A = 10\,\mathrm{mm^2}$.

| Rod | What is different from a | $\Delta L$ [mm] |
|---|---|---|
| a | nothing | 0.50 |
| b | twice the force | 1.00 |
| c | twice the length | 1.00 |
| d | twice the cross-section | 0.25 |
| e | aluminium instead of steel | 1.43 |

Compare the rows. Twice the force gives twice the extension. So does twice the length. Twice the cross-section halves it. Under the same force aluminium extends almost three times as much because it is less stiff: its modulus of elasticity is $E \approx 70\,\mathrm{GPa}$, while steel has $E \approx 200\,\mathrm{GPa}$.

:::premisli
A steel rod is three times as long as a and has twice the cross-section; the force is the same. Predict its extension.
---
$0.75\,\mathrm{mm}$. The length triples it, the cross-section halves it: $0.50\,\mathrm{mm} \cdot 3 / 2 = 0.75\,\mathrm{mm}$.
:::

**Rule.** The extension is directly proportional to the force and the length, and inversely proportional to the modulus and the cross-section:

$$\Delta L = \frac{F L}{E A}$$

This is not new physics: into $\Delta L = \varepsilon L$ substitute $\varepsilon = \sigma / E$ (Hooke's law), and then $\sigma = F / A$.

**Assumptions.** The bar is straight and prismatic (constant cross-section $A$), the material is homogeneous and linearly elastic: Hooke's law $\sigma = E\varepsilon$ holds up to the proportional limit $\sigma_\mathrm{p}$. We obtain the internal axial force $N$ by the **method of sections**: we cut the bar in our mind and calculate $N$ from the equilibrium of one part (tensile is positive). We assume that it acts at the centroid of the cross-section.

**Proposition.** If, under these assumptions, the cross-sections remain plane, perpendicular to the axis and parallel to one another (Bernoulli's hypothesis for axial loading), then the normal stress is uniform over the cross-section, $\sigma = N/A$.

*Proof.* By the hypothesis, two cross-sections a distance $\mathrm{d}x$ apart remain plane and parallel, so they only move apart in parallel, and therefore all the fibres between them have the same strain $\varepsilon$. By Hooke's law $\sigma = E\varepsilon$ is also the same everywhere. The equilibrium of a part of the bar gives $N = \int_A \sigma\,\mathrm{d}A = \sigma A$. $\square$

Near the places where the force enters the bar or the cross-section changes suddenly, the stress is not uniform; by **Saint-Venant's principle** it evens out over a distance of approximately one width of the cross-section. If $N$, $E$ or $A$ change from section to section, we add up the extensions of the sections, $\Delta L = \sum_i \frac{N_i L_i}{E_i A_i}$, and if they vary continuously, $\Delta L = \int_0^L \frac{N(x)}{E A(x)}\,\mathrm{d}x$.

The product $EA$ is called the **axial stiffness of the cross-section**. The bar behaves like a spring with constant $k = EA/L$: a longer bar is a softer spring. In tension $F > 0$ and $\Delta L > 0$, in compression both are negative. The formula holds as long as $|\sigma|$ is below the proportional limit $\sigma_\mathrm{p}$.

A bar in tension also narrows transversely: the transverse strain is $\varepsilon_\mathrm{q} = -\nu\,\varepsilon$, where $\nu$ is Poisson's ratio (steel $\nu \approx 0.3$).

**Strength condition.** A bar is sized correctly if $|\sigma| = |N|/A \le \sigma_\mathrm{dop} = R_\mathrm{e}/S$, where $R_\mathrm{e}$ is the yield strength and $S > 1$ the safety factor. For a slender bar in compression we also check **buckling**: a slender compressed bar can bow out sideways before it reaches the yield strength.

Be careful with units. It is easiest to calculate in $\mathrm{N}$ and $\mathrm{mm}$, since $1\,\mathrm{MPa} = 1\,\mathrm{N/mm^2}$ and $200\,\mathrm{GPa} = 200\,000\,\mathrm{MPa}$.

**Heat.** When we heat a steel bar by $\Delta T$, it extends even without a force. Measurements show the same pattern: a bar twice as long extends twice as much, and so does one heated twice as much. The material is described by the **coefficient of thermal expansion** $\alpha$ (steel $12 \cdot 10^{-6}\,\mathrm{K^{-1}}$, aluminium $23 \cdot 10^{-6}\,\mathrm{K^{-1}}$):

$$\Delta L_T = \alpha\, \Delta T\, L$$

The cross-section plays no part here. The thermal strain is $\varepsilon_T = \alpha\,\Delta T$.

**A fixed bar.** What if we fix a bar between rigid walls and heat it? A thought experiment in two steps helps:

1. We move the right-hand wall away. The bar extends freely by $\alpha\,\Delta T\,L$, and there is no stress.
2. We put the wall back. It has to push the bar back by the same amount, that is, with a compressive force $F$ for which $\dfrac{F L}{E A} = \alpha\,\Delta T\, L$.

We divide the equation by $L$ and multiply it by $E$ to get $F/A = E\,\alpha\,\Delta T$. Since the force is compressive, the stress takes a minus sign:

$$\sigma_T = -E\,\alpha\,\Delta T$$

The minus sign means compression. A cooled fixed bar ($\Delta T < 0$) is in tension.

**Statically indeterminate cases.** A fixed bar is statically indeterminate: equilibrium tells us only that the reactions of the walls are equal in size, not how large they are. The missing equation comes from the **compatibility condition for deformations**: the total extension must be what the supports allow. Here we add the mechanical and the thermal strain (superposition), $\varepsilon = \frac{\sigma}{E} + \alpha\,\Delta T$. The procedure is always the same: (1) equilibrium, (2) compatibility of deformations, (3) Hooke's law with the thermal term. For a fixed bar: $\varepsilon = 0$, so $\sigma = -E\alpha\,\Delta T$.

:::premisli
You have two identical steel bars fixed between walls, one $0.5\,\mathrm{m}$ long and the other $5\,\mathrm{m}$. You heat both by $30\,\mathrm{K}$. Free to expand, the longer one would extend ten times as much. Does it therefore also have a greater thermal stress? Explain without a formula.
---
The stress is the same. Free to expand, the longer bar would indeed extend ten times as much, but it has to be compressed by ten times the amount over ten times the length. The strain prevented by the wall is $\alpha\,\Delta T$ in both.
:::

If there is a gap $\delta$ between the bar and the wall, the bar first extends freely. The stress starts to grow only when the gap closes. The wall then prevents only the remainder $\alpha\,\Delta T\,L - \delta$, so for $\alpha\,\Delta T\,L > \delta$ the stress is $\sigma = -E\,\dfrac{\alpha\,\Delta T\,L - \delta}{L}$.

## Rešeni primeri

### Example 1: a shelf on a steel rod

A shelf with a heavy cast-iron pot hangs on a steel rod $1.5\,\mathrm{m}$ long with a cross-section of $20\,\mathrm{mm^2}$. The rod carries a force of $400\,\mathrm{N}$. By how much does it extend?

**Podatki:** $F = 400\,\mathrm{N}$, $L = 1.5\,\mathrm{m} = 1500\,\mathrm{mm}$, $A = 20\,\mathrm{mm^2}$, $E = 200\,000\,\mathrm{MPa}$
**Iščemo:** the extension $\Delta L$

:::formula
$\sigma = \dfrac{F}{A}$, $\varepsilon = \dfrac{\sigma}{E}$, $\Delta L = \varepsilon L$ (together $\Delta L = \dfrac{FL}{EA}$)
:::

**Rešitev:**

1. The stress, to see whether we are in the elastic region: $\sigma = \dfrac{400\,\mathrm{N}}{20\,\mathrm{mm^2}} = 20\,\mathrm{MPa}$. This is far below the limit for steel.
2. Strain: $\varepsilon = \dfrac{20\,\mathrm{MPa}}{200\,000\,\mathrm{MPa}} = 0.0001$.
3. Extension: $\Delta L = 0.0001 \cdot 1500\,\mathrm{mm} = 0.15\,\mathrm{mm}$.
4. Answer: the rod extends by $0.15\,\mathrm{mm}$, which is not visible to the naked eye.

### Example 2: an aluminium rail above the cooker

An aluminium rail for kitchen utensils is $800\,\mathrm{mm}$ long. When you cook, it warms up from $20\,^\circ\mathrm{C}$ to $60\,^\circ\mathrm{C}$. By how much does it extend if it is free to do so? What stress would arise if it were firmly fixed between two rigid cupboards?

**Podatki:** $L = 800\,\mathrm{mm}$, $\Delta T = 40\,\mathrm{K}$, $\alpha = 23 \cdot 10^{-6}\,\mathrm{K^{-1}}$, $E = 70\,000\,\mathrm{MPa}$
**Iščemo:** the free extension $\Delta L_T$ and the stress $\sigma_T$ when fixed

:::formula
$\Delta L_T = \alpha\,\Delta T\,L$, $\quad \sigma_T = -E\,\alpha\,\Delta T$
:::

**Rešitev:**

1. Free extension: $\Delta L_T = 23 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 40\,\mathrm{K} \cdot 800\,\mathrm{mm} \approx 0.74\,\mathrm{mm}$.
2. When the rail is fixed, the walls prevent the entire thermal strain $\varepsilon_T = \alpha\,\Delta T = 0.00092$.
3. Stress: $\sigma_T = -70\,000\,\mathrm{MPa} \cdot 0.00092 \approx -64.4\,\mathrm{MPa}$.
4. Answer: a free rail extends by approximately $0.74\,\mathrm{mm}$. A fixed one would be compressed with a stress of about $64\,\mathrm{MPa}$, which is enough for a thin rail to bow out.

### Example 3: an oven shelf with a gap

A steel oven shelf is $450\,\mathrm{mm}$ long. At $20\,^\circ\mathrm{C}$ the total gap between it and the oven walls is $0.6\,\mathrm{mm}$. At what temperature does the shelf touch both walls? What is the stress in it at $220\,^\circ\mathrm{C}$ if the walls are rigid? How large would the gap have to be for the stress at $220\,^\circ\mathrm{C}$ not to exceed $100\,\mathrm{MPa}$ (compression)?

**Podatki:** $L = 450\,\mathrm{mm}$, $\delta = 0.6\,\mathrm{mm}$, $T_0 = 20\,^\circ\mathrm{C}$, $T = 220\,^\circ\mathrm{C}$, $\alpha = 12 \cdot 10^{-6}\,\mathrm{K^{-1}}$, $E = 200\,000\,\mathrm{MPa}$
**Iščemo:** the contact temperature $T_d$, the stress $\sigma$ at $220\,^\circ\mathrm{C}$ and the smallest gap $\delta_\mathrm{min}$ for $|\sigma| \le 100\,\mathrm{MPa}$

:::formula
Contact: $\alpha\,\Delta T_d\,L = \delta$. Stress: $\sigma = -E\,\dfrac{\alpha\,\Delta T\,L - \delta}{L}$
:::

**Rešitev:**

1. The gap closes when the free extension equals $\delta$: $\Delta T_d = \dfrac{0.6\,\mathrm{mm}}{12 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 450\,\mathrm{mm}} \approx 111\,\mathrm{K}$.
2. Contact temperature: $T_d \approx 20\,^\circ\mathrm{C} + 111\,\mathrm{K} \approx 131\,^\circ\mathrm{C}$.
3. At $220\,^\circ\mathrm{C}$ we have $\Delta T = 200\,\mathrm{K}$, and the free extension would be $12 \cdot 10^{-6} \cdot 200 \cdot 450\,\mathrm{mm} = 1.08\,\mathrm{mm}$.
4. The walls prevent only the part beyond the gap: $1.08\,\mathrm{mm} - 0.6\,\mathrm{mm} = 0.48\,\mathrm{mm}$.
5. Prevented strain: $\varepsilon = \dfrac{0.48\,\mathrm{mm}}{450\,\mathrm{mm}} \approx 0.00107$, stress $\sigma \approx -200\,000\,\mathrm{MPa} \cdot 0.00107 \approx -213\,\mathrm{MPa}$.
6. The reverse question: at $|\sigma| = 100\,\mathrm{MPa}$ the wall may prevent only $\dfrac{100\,\mathrm{MPa}}{200\,000\,\mathrm{MPa}} \cdot 450\,\mathrm{mm} = 0.225\,\mathrm{mm}$.
7. The gap has to take up the rest: $\delta_\mathrm{min} = 1.08\,\mathrm{mm} - 0.225\,\mathrm{mm} = 0.855\,\mathrm{mm}$.
8. Answer: the shelf touches the walls at about $131\,^\circ\mathrm{C}$; at $220\,^\circ\mathrm{C}$ it would be compressed with about $213\,\mathrm{MPa}$, close to the yield strength of ordinary steel. For at most $100\,\mathrm{MPa}$ we would need a gap of at least $0.86\,\mathrm{mm}$. This is why real oven shelves simply rest on their runners and are free to slide.

### Example 4: your turn

A kitchen lamp hangs on a steel wire $2\,\mathrm{m}$ long with a diameter of $2\,\mathrm{mm}$. When you hang it up, the wire extends by $0.5\,\mathrm{mm}$. With what force does the lamp pull?

**Podatki:** $L = 2000\,\mathrm{mm}$, $d = 2\,\mathrm{mm}$, $\Delta L = 0.5\,\mathrm{mm}$, $E = 200\,000\,\mathrm{MPa}$
**Iščemo:** the force $F$

:::formula
$F = \dfrac{E A\,\Delta L}{L}$, $\quad A = \dfrac{\pi d^2}{4}$
:::

**Rešitev:**

1. The unknown is the force, so we rearrange $\Delta L = \dfrac{FL}{EA}$ into $F = \dfrac{EA\,\Delta L}{L}$.
2. Cross-section: $A = \dfrac{\pi \cdot (2\,\mathrm{mm})^2}{4} \approx 3.14\,\mathrm{mm^2}$.
3. Substitute and calculate it yourself, then check:

:::premisli
What is $F$? What mass of lamp does this correspond to?
---
$F = \dfrac{200\,000\,\mathrm{MPa} \cdot 3.14\,\mathrm{mm^2} \cdot 0.5\,\mathrm{mm}}{2000\,\mathrm{mm}} \approx 157\,\mathrm{N}$, which corresponds to a mass of about $16\,\mathrm{kg}$ ($m = F/g$).
:::

## Pogoste napake

- **Mixing metres and millimetres.** Anyone who inserts $L$ in metres but $\Delta L$ in millimetres gets a modulus that is wrong by a factor of a thousand. Calculate in $\mathrm{N}$, $\mathrm{mm}$ and $\mathrm{MPa}$.
- **“A fixed bar does not extend, so there is no stress in it.”** Quite the opposite: the stress arises because the wall prevents the extension that the bar would otherwise have. The stress depends on the *prevented* strain $\alpha\,\Delta T$.
- **Wrong sign.** A heated fixed bar would like to extend and the wall pushes it back, so it is **compressed**, not in tension. You get tensile stress on cooling.
- **“A longer bar has a greater thermal stress.”** A longer bar extends more when free, but it is also compressed over a greater length. The length cancels: $\sigma_T = -E\alpha\,\Delta T$. Length matters only when there is a gap.
- **“Same stress, same extension.”** With the same force and cross-section, steel and aluminium have the same $\sigma$, but aluminium extends almost three times as much because its $E$ is smaller.

## Povzetek

- Axial loading: the force acts along the axis, and the stress $\sigma = F/A$ is uniform over the cross-section.
- Extension of a bar: $\Delta L = \dfrac{FL}{EA}$; $EA$ is the axial stiffness, and the bar acts as a spring with $k = EA/L$.
- Free thermal expansion: $\Delta L_T = \alpha\,\Delta T\,L$, regardless of the cross-section.
- A fixed bar on heating: $\sigma_T = -E\alpha\,\Delta T$ (compression), independent of length and cross-section. With a gap $\delta$ only the remainder $\alpha\,\Delta T\,L - \delta$ counts.
- Calculate in $\mathrm{N}$, $\mathrm{mm}$, $\mathrm{MPa}$; steel $E = 200\,\mathrm{GPa}$, $\alpha = 12 \cdot 10^{-6}\,\mathrm{K^{-1}}$.

## Za izpit

You must be able to state:

- the assumptions of axial loading (prismatic bar, homogeneous linearly elastic material, force at the centroid) and the method of sections for the internal force $N$;
- the proof that, under Bernoulli's hypothesis, $\sigma = N/A$ is uniform over the cross-section, and where this does not hold (Saint-Venant's principle);
- the derivation of $\Delta L = \frac{NL}{EA}$ and, in general, $\Delta L = \int_0^L \frac{N}{EA}\,\mathrm{d}x$, also for a bar under its own weight;
- the strength condition $|\sigma| \le R_\mathrm{e}/S$ and the transverse strain $\varepsilon_\mathrm{q} = -\nu\varepsilon$;
- how to solve statically indeterminate cases (equilibrium, compatibility, $\varepsilon = \sigma/E + \alpha\,\Delta T$) and the derivation of $\sigma_T = -E\alpha\,\Delta T$.

### Problem 1

A steel bar ($L_1 = 300\,\mathrm{mm}$, $A_1 = 400\,\mathrm{mm^2}$, $E_1 = 200\,\mathrm{GPa}$, $\alpha_1 = 12 \cdot 10^{-6}\,\mathrm{K^{-1}}$) and an aluminium bar ($L_2 = 200\,\mathrm{mm}$, $A_2 = 800\,\mathrm{mm^2}$, $E_2 = 70\,\mathrm{GPa}$, $\alpha_2 = 23 \cdot 10^{-6}\,\mathrm{K^{-1}}$) are placed in series between rigid walls, with the steel bar attached to the left-hand wall. At assembly there is a gap $\delta = 0.1\,\mathrm{mm}$ between the aluminium bar and the right-hand wall. The assembly is heated uniformly by $\Delta T = 50\,\mathrm{K}$. (a) At what temperature rise does the gap close? (b) Calculate the stresses in both bars. (c) By how much and in which direction does the joint between the bars move?

**Rešitev:**

1. (a) Free extension of the assembly per kelvin: $\alpha_1 L_1 + \alpha_2 L_2 = 0.0036 + 0.0046 = 0.0082\,\mathrm{mm/K}$, so the gap closes at $\Delta T_d = 0.1/0.0082 \approx 12.2\,\mathrm{K}$.
2. (b) Free extensions at $50\,\mathrm{K}$: steel $12 \cdot 10^{-6} \cdot 50 \cdot 300 = 0.18\,\mathrm{mm}$, aluminium $23 \cdot 10^{-6} \cdot 50 \cdot 200 = 0.23\,\mathrm{mm}$, together $0.41\,\mathrm{mm}$.
3. Equilibrium: the bars are in series, so the same compressive force $N$ acts in both.
4. Compatibility: the total extension may only be $\delta$, so the force must take away $0.41 - 0.1 = 0.31\,\mathrm{mm}$: $N\big(\frac{L_1}{E_1 A_1} + \frac{L_2}{E_2 A_2}\big) = 0.31\,\mathrm{mm}$.
5. Compliances: $\frac{300}{200\,000 \cdot 400} = 3.75 \cdot 10^{-6}\,\mathrm{mm/N}$ and $\frac{200}{70\,000 \cdot 800} \approx 3.571 \cdot 10^{-6}\,\mathrm{mm/N}$, sum $7.321 \cdot 10^{-6}\,\mathrm{mm/N}$.
6. $N = 0.31/(7.321 \cdot 10^{-6}) \approx 42\,340\,\mathrm{N}$, compressive.
7. Stresses: $\sigma_1 = -42\,340/400 \approx -105.9\,\mathrm{MPa}$, $\sigma_2 = -42\,340/800 \approx -52.9\,\mathrm{MPa}$.
8. (c) Overall, the steel extends by $0.18 - 42\,340 \cdot 3.75 \cdot 10^{-6} \approx 0.18 - 0.159 = 0.021\,\mathrm{mm}$; as a check, the aluminium by $0.23 - 0.151 = 0.079\,\mathrm{mm}$, and the sum is $0.1\,\mathrm{mm} = \delta$.
9. Answer: the gap closes at a temperature rise of about $12\,\mathrm{K}$; at $50\,\mathrm{K}$ the steel is compressed with about $106\,\mathrm{MPa}$ and the aluminium with about $53\,\mathrm{MPa}$; the joint moves by about $0.021\,\mathrm{mm}$ towards the right-hand wall.

### Problem 2

State the assumptions under which the normal stress in an axially loaded bar is uniform. Derive $\Delta L = \int_0^L \frac{N(x)}{E A(x)}\,\mathrm{d}x$ and, from it, the extension of a prismatic bar hanging under its own weight. Explain, with justification, whether this extension decreases if we increase the cross-section of the bar, and calculate it for a steel bar of length $100\,\mathrm{m}$ ($\rho = 7850\,\mathrm{kg/m^3}$, $E = 200\,\mathrm{GPa}$, $g = 9.81\,\mathrm{m/s^2}$).

**Rešitev:**

1. Assumptions: a straight bar, a homogeneous linearly elastic material, $N$ at the centroid, cross-sections remain plane (Bernoulli), and we consider a cross-section far enough from where the force is introduced (Saint-Venant). Then $\sigma = N/A$.
2. A small piece of length $\mathrm{d}x$ has $\varepsilon = \frac{\sigma}{E} = \frac{N(x)}{E A(x)}$ and extends by $\varepsilon\,\mathrm{d}x$.
3. We add up all the small pieces: $\Delta L = \int_0^L \frac{N(x)}{E A(x)}\,\mathrm{d}x$.
4. Own weight: with $x$ measured from the lower end, the cross-section at height $x$ carries the weight of the part below it, $N(x) = \rho g A x$.
5. $\Delta L = \int_0^L \frac{\rho g A x}{E A}\,\mathrm{d}x = \frac{\rho g}{E} \cdot \frac{L^2}{2} = \frac{\rho g L^2}{2E}$.
6. $A$ cancels: a larger cross-section means a proportionally greater weight, so the extension does not decrease.
7. Numerically: $\Delta L = \frac{7850 \cdot 9.81 \cdot 100^2}{2 \cdot 200 \cdot 10^9}\,\mathrm{m} \approx 1.93 \cdot 10^{-3}\,\mathrm{m}$.
8. Answer: the extension is $\frac{\rho g L^2}{2E}$, independent of the cross-section; for $100\,\mathrm{m}$ of steel it is about $1.9\,\mathrm{mm}$, and the greatest stress is at the top, where $N = \rho g A L$, that is, $\sigma = \rho g L \approx 7.7\,\mathrm{MPa}$.

## Drugače: Korak za korakom s številkami

Take a steel bar $1000\,\mathrm{mm}$ long with a cross-section of $50\,\mathrm{mm^2}$, fixed between rigid walls, and heat it by $50\,\mathrm{K}$. Let us follow the millimetres.

1. Without walls: $\Delta L_T = 12 \cdot 10^{-6} \cdot 50 \cdot 1000\,\mathrm{mm} = 0.6\,\mathrm{mm}$.
2. The walls have to shorten the bar by these $0.6\,\mathrm{mm}$. Strain: $\varepsilon = 0.6 / 1000 = 0.0006$.
3. Stress from Hooke's law: $\sigma = 200\,000\,\mathrm{MPa} \cdot 0.0006 = 120\,\mathrm{MPa}$, compressive.
4. Force on the wall: $F = \sigma A = 120\,\mathrm{MPa} \cdot 50\,\mathrm{mm^2} = 6000\,\mathrm{N}$, approximately the weight of eight adults.
5. Check with a bar twice as long: in step 1 you get $1.2\,\mathrm{mm}$, in step 2 $1.2/2000$, which is again $0.0006$. The stress stays $120\,\mathrm{MPa}$.

## Drugače: Uporaba v stroki

- **Pipelines in chemical plants.** A steel steam pipeline of length $50\,\mathrm{m}$, heated from $20\,^\circ\mathrm{C}$ to $180\,^\circ\mathrm{C}$, extends freely by $12 \cdot 10^{-6} \cdot 160 \cdot 50\,000\,\mathrm{mm} = 96\,\mathrm{mm}$. If fixed, it would have $\sigma_T = -384\,\mathrm{MPa}$, more than the yield strength of S235 steel. A pipeline therefore has fixed points, sliding supports and expansion joints (U-loops or corrugated bellows).
- **Bolted joints.** A bolt on a reactor flange is a spring with stiffness $EA/L$. With the prescribed preload (torque wrench) the gasket must stay compressed under pressure and heating as well.
- **Lifting equipment.** Ropes, chains and hanger rods are sized by the strength condition with a safety factor and are tested periodically as required by regulations.
- **Continuous welded rail.** Welded rails are fixed; they are therefore laid at a neutral temperature so that the compressive stress in summer does not cause the track to buckle.
- **Tensile test** (SIST EN ISO 6892-1): $E$ and $R_\mathrm{e}$ are determined from the $\sigma$–$\varepsilon$ diagram, and the extension is measured with an extensometer.

Thermal expansion must either be allowed for, or the stress it causes must be calculated.

## Drugače: Bolj natančno

The formula $\Delta L = FL/(EA)$ assumes that $F$, $E$ and $A$ are constant along the bar. In general we add up the deformations of short pieces $\mathrm{d}x$:

$$\Delta L = \int_0^L \frac{N(x)}{E\,A(x)}\,\mathrm{d}x$$

where $N(x)$ is the internal axial force. For a bar hanging under its own weight (density $\rho$), $N(x) = \rho g A x$, measured from the lower end, and

$$\Delta L = \frac{\rho g L^2}{2E}$$

This is half the extension that the whole weight would cause if it acted at the lower end.

The total strain is the sum of the mechanical and the thermal strain: $\varepsilon = \dfrac{\sigma}{E} + \alpha\,\Delta T$. For a fixed bar $\varepsilon = 0$, hence $\sigma = -E\alpha\,\Delta T$.

## Preveri se

? We load a steel bar with an increasing force. Which measurement corresponds to an elastic bar?
- $F$: 100, 200, 300 N; $\Delta L$: 0.05; 0.20; 0.45 mm
~ Here the extension grows with the square of the force. According to $\Delta L = FL/(EA)$ the relationship is linear.
+ $F$: 100, 200, 300 N; $\Delta L$: 0.05; 0.10; 0.15 mm
- $F$: 100, 200, 300 N; $\Delta L$: 0.05; 0.05; 0.05 mm
~ The extension does not depend only on the material and the length: a larger force gives a larger stress and a larger extension.
> In the elastic region $\Delta L$ is directly proportional to $F$: twice the force, twice the extension.

? A steel bar and an aluminium bar of equal length have the same cross-section and carry the same force. Approximately how many times as much does the aluminium bar extend?
- The same, because they have the same stress.
~ The stress is indeed the same, but the strain is $\sigma/E$ and depends on the material.
- Approximately twice as much, because $\alpha$ of aluminium is approximately twice as large.
~ The coefficient $\alpha$ describes expansion due to heat, not due to force. What counts here is the modulus $E$.
+ Approximately three times as much.
- Approximately a third as much.
~ A less stiff material (smaller $E$) extends more, not less, because $E$ is in the denominator.
> $\Delta L \propto 1/E$, and the ratio of the moduli is $200/70 \approx 2.9$.

? Why is the thermal stress in a bar fixed between rigid walls independent of its length?
- Because a fixed bar does not extend at all, so length does not matter.
~ It is true that it does not extend, but the stress arises all the same. The reason lies in the ratio of the prevented extension to the length.
+ Because the prevented extension is proportional to the length, and the strain $\alpha\,\Delta T$ therefore does not depend on it.
- It is not independent: a longer bar has a greater stress because it expands more.
~ A longer bar expands more, but it is compressed over a greater length. The ratio stays $\alpha\,\Delta T$.
> $\sigma = E\,\dfrac{\alpha\,\Delta T\,L}{L} = E\alpha\,\Delta T$: the length cancels.

? A bar $2\,\mathrm{m}$ long with a cross-section of $50\,\mathrm{mm^2}$ extends by $2\,\mathrm{mm}$ under a force of $10\,\mathrm{kN}$. What is the modulus of elasticity?
- $200\,\mathrm{MPa}$
~ You get this if you insert $L$ in metres but $\Delta L$ in millimetres. Both lengths must be in the same units.
+ $200\,\mathrm{GPa}$
- $0.2\,\mathrm{MPa}$
~ The ratio is inverted here: the strain is $\Delta L / L$, not $L/\Delta L$.
> $E = \dfrac{FL}{A\,\Delta L} = \dfrac{10\,000\,\mathrm{N} \cdot 2000\,\mathrm{mm}}{50\,\mathrm{mm^2} \cdot 2\,\mathrm{mm}} = 200\,000\,\mathrm{MPa} = 200\,\mathrm{GPa}$.

? A steel hot-water pipe is firmly attached at both ends. When hot water starts to flow, it heats up by $30\,\mathrm{K}$. What stress arises in the pipe?
- $72\,\mathrm{MPa}$, tensile
~ The heated pipe would like to extend and the attachments push it back, so it is compressed.
- $0\,\mathrm{MPa}$, because the pipe cannot extend
~ The stress arises precisely because the extension is prevented.
+ $72\,\mathrm{MPa}$, compressive
- It cannot be calculated without the length of the pipe.
~ When it is fixed without a gap, the length cancels: $\sigma = E\alpha\,\Delta T$.
> $\sigma = 200\,000\,\mathrm{MPa} \cdot 12 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 30\,\mathrm{K} = 72\,\mathrm{MPa}$, compressive. This is why long pipes have expansion joints.

:::simboli
L | length of the bar | | m | ΔL is the extension of the bar
F | axial force | F = \dfrac{E A\,\Delta L}{L} | N |
E | modulus of elasticity | | Pa | steel ≈ 200 GPa, aluminium ≈ 70 GPa
A | cross-sectional area | A = \dfrac{\pi d^2}{4} | m^2 | for a round bar
\Delta L_T | free thermal extension | \Delta L_T = \alpha\,\Delta T\,L | m |
\alpha | coefficient of thermal expansion | | K^{-1} | steel 12 · 10⁻⁶ K⁻¹
T | temperature of the bar | | K | ΔT is the temperature rise of the bar
\sigma_T | thermal stress in a fixed bar | \sigma_T = -E\,\alpha\,\Delta T | Pa | negative: compressive stress
N | internal axial force | | N | under own weight N(x) = ρgAx
x | position of the cross-section, measured from the lower end | | m |
\rho | density of the material | | kg/m^3 |
g | gravitational acceleration | | m/s^2 | 9{,}81 m/s²
\sigma | normal stress | \sigma = \dfrac{F}{A} | Pa | in the examples in MPa (N/mm²)
\varepsilon | strain (relative extension) | \varepsilon = \dfrac{\Delta L}{L} | – | by Hooke's law ε = σ/E
\Delta T_d | temperature rise at which the gap closes | \alpha\,\Delta T_d\,L = \delta | K |
\delta | gap between the bar and the wall | | m |
d | diameter of the bar | | m |
\nu | Poisson's ratio | \varepsilon_\mathrm{q} = -\nu\,\varepsilon | – | steel ≈ 0.3
R_\mathrm{e} | yield strength | | Pa |
S | safety factor | \sigma_\mathrm{dop} = R_\mathrm{e}/S | – | S > 1
:::
