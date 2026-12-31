---
izvirnik: be2167a231d1
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On a winter car journey you leave a bottle of water in the boot overnight. In the morning the thermometer in the car shows $-8\,^\circ\mathrm{C}$, but the water is still liquid. You open the bottle and knock its base against the bumper. Within a few seconds ice needles grow from the point of impact and the bottle fills with slush.

On the same morning the windscreen is covered with frost. The ice “flowers” are not evenly distributed. Each grows from a single point, from a scratch or a speck of dust, and spreads until it meets its neighbour. Where they meet, a sharp boundary remains.

The same idea in both cases: a new solid phase does not form everywhere at once. First it needs a **nucleus**, a tiny seed, and only then does it grow. The casting of metals works in exactly the same way. How many nuclei form and how they grow determines the **microstructure** of the casting, and this in turn determines its strength, toughness and machinability. Under a microscope an etched cross-section of a casting looks like a map of municipalities: each “municipality” is one crystal grain, and each border between them is a grain boundary.

## Razlaga

**1. One example: a copper nucleus.** We cool a melt of pure copper to $\Delta T = 236\,\mathrm{K}$ below its melting point $T_m = 1358\,\mathrm{K}$. The difference between the melting point and the actual temperature of the melt is called the **undercooling** $\Delta T$.

Because of thermal motion, atoms in the melt are constantly arranging themselves for a moment into tiny spheres with the FCC (face-centred cubic) crystal structure. Whether such a cluster of radius $r$ survives is decided by the change in Gibbs free energy $\Delta G$. There are two contributions.

- **Volume.** Below the melting point the solid phase has a lower free energy than the melt. Every cubic metre of solid brings a saving $\Delta G_v$, which we calculate from the **latent heat of fusion per unit volume** $\Delta H_f$: $\Delta G_v = \dfrac{\Delta H_f\,\Delta T}{T_m}$. For copper $\Delta H_f = 1.77 \cdot 10^{9}\,\mathrm{J/m^3}$, so $\Delta G_v \approx 3.08 \cdot 10^{8}\,\mathrm{J/m^3}$.
- **Surface.** The interface between the solid and the melt costs energy. Per square metre this is the **interfacial energy** $\gamma$, for copper $0.200\,\mathrm{J/m^2}$.

The saving grows with $r^3$, the cost of the surface with $r^2$. Let us calculate both for a few radii (all energies in $10^{-19}\,\mathrm{J}$):

| $r$ [nm] | volume | surface | $\Delta G$ |
|---|---|---|---|
| 0.5 | −1.6 | +6.3 | +4.7 |
| 1.0 | −12.9 | +25.1 | +12.2 |
| 1.3 | −28.3 | +42.5 | +14.2 |
| 2.0 | −103.1 | +100.5 | −2.5 |
| 3.0 | −347.9 | +226.2 | −121.7 |

:::premisli
Below the melting point the solid phase is more stable than the melt. Predict from the table: does a sphere with $r = 1.0\,\mathrm{nm}$ grow or dissolve? Why?
---
For small $r$ the sphere has a large surface compared with its volume. The surface term ($\propto r^2$) outweighs the saving ($\propto r^3$), so growing to $1.1\,\mathrm{nm}$ would increase the energy even further. The system moves towards lower $\Delta G$, which for such a sphere means breaking up.
:::

Up to approximately $1.3\,\mathrm{nm}$ the value of $\Delta G$ increases, then it falls. A sphere to the left of the peak prefers to dissolve, since growth would cost it energy. A sphere that happens to get over the peak lowers its energy by growing and continues to grow. We call it a **stable nucleus**.

**2. Generalisation: the critical radius.** For a sphere with any $r$

$$\Delta G = -\tfrac{4}{3}\pi r^3\,\Delta G_v + 4\pi r^2\,\gamma$$

The peak of the curve lies at the **critical radius** $r_{cr}$, and the height of the peak is the **energy barrier to nucleation** $\Delta G_{cr}$:

$$r_{cr} = \frac{2\gamma}{\Delta G_v} = \frac{2\gamma\,T_m}{\Delta H_f\,\Delta T}$$

$$\Delta G_{cr} = \frac{16\pi\gamma^3}{3\,\Delta G_v^2}$$

For our copper $r_{cr} \approx 1.30\,\mathrm{nm}$ (approximately 780 atoms) and $\Delta G_{cr} \approx 1.42 \cdot 10^{-18}\,\mathrm{J}$. **Nucleation** is the formation of such stable nuclei.

The formulas tell us two things. Greater undercooling means a smaller $r_{cr}$, and the barrier even falls with the square, $\Delta G_{cr} \propto 1/\Delta T^2$. At $\Delta T = 0$, $r_{cr}$ is infinite, so nothing solidifies exactly at the melting point.

**3. Homogeneous and heterogeneous nucleation.** A nucleus in the middle of a pure melt forms by **homogeneous nucleation**. For this copper would need an undercooling of more than $200\,\mathrm{K}$. Real castings solidify at an undercooling of just a few kelvins. This is because nuclei form on existing surfaces: on the mould wall, on oxide particles and on deliberately added **inoculants** (e.g. $\mathrm{TiB_2}$ particles in aluminium alloys). This is **heterogeneous nucleation**.

On a substrate a nucleus is not a whole sphere but a cap with a **wetting angle** (contact angle) $\theta$, which is the angle between the surface of the cap and the substrate. For the same $r_{cr}$ it needs fewer atoms, so the barrier is lower:

$$\Delta G_{het} = S\,\Delta G_{cr}$$

$$S = \frac{(2+\cos\theta)(1-\cos\theta)^2}{4}$$

The factor $S$ is between $0$ and $1$. The better the nucleus “wets” the substrate (the smaller $\theta$), the smaller it is.

:::premisli
Predict: does a casting with an added inoculant have larger or smaller grains than an identical casting without one?
---
Smaller. The inoculant offers many sites for heterogeneous nucleation. There are many nuclei, and each has less melt available before it runs into its neighbours, so there are more grains and they are finer.
:::

**4. Growth and dendrites.** A stable nucleus grows as atoms from the melt attach to it. This releases latent heat, which the mould must carry away. If the melt ahead of the interface is undercooled, every bump grows faster than its surroundings, since it reaches into colder melt. The bumps develop into **dendrites**, little trees with main branches in preferred crystal directions ($\langle 100 \rangle$ for cubic metals). An alloy solidifies over a temperature interval (see the phase diagram), so melt richer in the alloying element collects between the branches. This produces **segregation**: a non-uniform composition between the core and the edge of a grain.

A **crystal grain** is a region with the same orientation of the crystal lattice, grown from a single nucleus. The branches of the dendrite gradually fill in, and growth stops when the grain meets neighbouring grains. There a **grain boundary** remains, a thin band of disordered atoms.

**5. The microstructure of a casting.** On the cross-section of an ingot there are three zones from the wall towards the centre:

1. **chill zone**: a thin band of fine equiaxed grains; the cold wall gives large undercooling and many nuclei;
2. **columnar zone**: long grains that grow against the heat flow towards the centre; the winners are those with a $\langle 100 \rangle$ direction parallel to the heat flow;
3. **central equiaxed zone**: grains from broken-off dendrite branches and from nuclei in the undercooled centre.

We reduce the grain size by faster cooling (a permanent metal mould instead of a sand mould), with inoculants or by stirring the melt. Fine grains pay off: grain boundaries stop dislocations (line defects whose motion is plastic deformation), so by the **Hall-Petch relation** the yield strength $\sigma_y$ increases as the mean grain diameter $d$ decreases:

$$\sigma_y = \sigma_0 + k\,d^{-1/2}$$

We measure the grain size on a micrograph by the **linear intercept method**: we draw a line of length $L$ across the image, count its intersections with grain boundaries $N$ and take the magnification $M$ into account. The mean intercept length $\bar{l}$ is

$$\bar{l} = \frac{L}{N\,M}$$

## Rešeni primeri

### Example 1: the critical radius of nickel

A nickel melt is undercooled by $319\,\mathrm{K}$. What is the critical radius of a nucleus in homogeneous nucleation?

**Podatki:** $\gamma = 0.255\,\mathrm{J/m^2}$, $T_m = 1728\,\mathrm{K}$, $\Delta H_f = 2.53 \cdot 10^{9}\,\mathrm{J/m^3}$, $\Delta T = 319\,\mathrm{K}$
**Iščemo:** the critical radius $r_{cr}$

:::formula
$r_{cr} = \dfrac{2\gamma\,T_m}{\Delta H_f\,\Delta T}$
:::

**Rešitev:**

1. Numerator: $2 \cdot 0.255 \cdot 1728 = 881.28$, in units of $\mathrm{J\,K/m^2}$.
2. Denominator: $2.53 \cdot 10^{9} \cdot 319 = 8.0707 \cdot 10^{11}$, in units of $\mathrm{J\,K/m^3}$.
3. Quotient: $r_{cr} \approx 1.09 \cdot 10^{-9}\,\mathrm{m}$, because $\mathrm{J\,K}$ cancels and $\mathrm{m}$ remains.
4. Answer: the critical radius is approximately $1.09\,\mathrm{nm}$, which is only a few interatomic distances.

### Example 2: a nucleus on the mould wall

An iron melt is undercooled by $295\,\mathrm{K}$. What is the barrier to homogeneous nucleation, and what is the barrier to nucleation on a mould wall with a wetting angle of $40^\circ$?

**Podatki:** $\gamma = 0.204\,\mathrm{J/m^2}$, $T_m = 1811\,\mathrm{K}$, $\Delta H_f = 1.85 \cdot 10^{9}\,\mathrm{J/m^3}$, $\Delta T = 295\,\mathrm{K}$, $\theta = 40^\circ$
**Iščemo:** $\Delta G_{cr}$ and $\Delta G_{het}$

:::formula
$\Delta G_v = \dfrac{\Delta H_f\,\Delta T}{T_m}$, $\Delta G_{cr} = \dfrac{16\pi\gamma^3}{3\,\Delta G_v^2}$
$\Delta G_{het} = S\,\Delta G_{cr}$, $S = \dfrac{(2+\cos\theta)(1-\cos\theta)^2}{4}$
:::

**Rešitev:**

1. Driving force: $\Delta G_v = \dfrac{1.85 \cdot 10^{9} \cdot 295}{1811} \approx 3.01 \cdot 10^{8}\,\mathrm{J/m^3}$.
2. Homogeneous barrier: $\Delta G_{cr} = \dfrac{16\pi \cdot 0.204^3}{3 \cdot (3.01 \cdot 10^{8})^2} \approx 1.57 \cdot 10^{-18}\,\mathrm{J}$.
3. Shape factor of the cap: $\cos 40^\circ \approx 0.766$, so $S = \dfrac{2.766 \cdot 0.234^2}{4} \approx 0.0379$.
4. Heterogeneous barrier: $\Delta G_{het} \approx 0.0379 \cdot 1.57 \cdot 10^{-18}\,\mathrm{J} \approx 5.9 \cdot 10^{-20}\,\mathrm{J}$.
5. Answer: at the wall the barrier is approximately $26$ times lower than in the middle of the melt. That is why a casting starts to solidify at the wall and already at a small undercooling.

### Example 3: a map of grains with a scale

We read a micrograph like a hiking map: we divide the distance in the image by the scale to get the real one. We take two samples from a brass casting. Sample A is from the chill zone, imaged at a magnification of $200\times$. A line of length $100\,\mathrm{mm}$ crosses $40$ grain boundaries. Sample B is from the centre, imaged at $50\times$, and the same line crosses $25$ boundaries. By what fraction is the yield strength of sample A greater than the yield strength of sample B? For this brass $\sigma_0 = 25\,\mathrm{MPa}$ and $k = 12.5\,\mathrm{MPa\,mm^{1/2}}$. Take $d \approx \bar{l}$.

**Podatki:** $L = 100\,\mathrm{mm}$; A: $N_A = 40$, $M_A = 200$; B: $N_B = 25$, $M_B = 50$; $\sigma_0 = 25\,\mathrm{MPa}$, $k = 12.5\,\mathrm{MPa\,mm^{1/2}}$
**Iščemo:** $\bar{l}_A$, $\bar{l}_B$, the yield strengths $\sigma_{y,A}$ and $\sigma_{y,B}$

:::formula
$\bar{l} = \dfrac{L}{N\,M}$, then $\sigma_y = \sigma_0 + k\,d^{-1/2}$
:::

**Rešitev:**

1. Sample A: $\bar{l}_A = \dfrac{100\,\mathrm{mm}}{40 \cdot 200} = 0.0125\,\mathrm{mm}$, which is $12.5\,\mu\mathrm{m}$.
2. Sample B: $\bar{l}_B = \dfrac{100\,\mathrm{mm}}{25 \cdot 50} = 0.08\,\mathrm{mm}$, which is $80\,\mu\mathrm{m}$. B has fewer intersections in the image, but the lower magnification matters even more.
3. Yield strength of A: $\sigma_{y,A} = 25 + \dfrac{12.5}{\sqrt{0.0125}} \approx 25 + 111.8 = 136.8\,\mathrm{MPa}$.
4. Yield strength of B: $\sigma_{y,B} = 25 + \dfrac{12.5}{\sqrt{0.08}} \approx 25 + 44.2 = 69.2\,\mathrm{MPa}$.
5. Ratio: $\dfrac{136.8}{69.2} \approx 1.98$.
6. Answer: the grains at the wall are about six times finer, and the yield strength there is approximately twice as large (greater by about $98\,\%$).

### Example 4: your turn

At what undercooling would the critical radius of a copper nucleus be $2.0\,\mathrm{nm}$?

**Podatki:** $\gamma = 0.200\,\mathrm{J/m^2}$, $T_m = 1358\,\mathrm{K}$, $\Delta H_f = 1.77 \cdot 10^{9}\,\mathrm{J/m^3}$, $r_{cr} = 2.0 \cdot 10^{-9}\,\mathrm{m}$
**Iščemo:** the undercooling $\Delta T$

:::formula
$\Delta T = \dfrac{2\gamma\,T_m}{\Delta H_f\,r_{cr}}$
:::

**Rešitev:**

1. We rearrange the formula for $r_{cr}$ so that $\Delta T$ is alone on the left.
2. Numerator: $2 \cdot 0.200 \cdot 1358 = 543.2$.
3. Calculate the denominator and the quotient yourself, then check:

:::premisli
What is the denominator $1.77 \cdot 10^{9} \cdot 2.0 \cdot 10^{-9}$, and what is $\Delta T$?
---
The denominator is $3.54$, so $\Delta T = \dfrac{543.2}{3.54} \approx 153\,\mathrm{K}$. A larger $r_{cr}$ than at $236\,\mathrm{K}$ ($1.30\,\mathrm{nm}$) means a smaller undercooling, as we expect.
:::

## Pogoste napake

- **“A metal starts to solidify exactly at its melting point.”** At $T_m$ we have $\Delta G_v = 0$ and $r_{cr}$ is infinite, so there is no stable nucleus. At least a small undercooling is always needed; in castings it is only a few kelvins thanks to heterogeneous nucleation.
- **“Every cluster of solid atoms grows into a grain.”** Clusters with $r < r_{cr}$ dissolve because growth would increase $\Delta G$. A grain grows only from a nucleus that exceeds $r_{cr}$.
- **“Greater undercooling gives larger nuclei and larger grains.”** The opposite: $r_{cr}$ and $\Delta G_{cr}$ decrease with undercooling, there are more nuclei and the grains are finer.
- **“Slow cooling gives fine grains because the atoms have time to arrange themselves.”** Slow cooling means small undercooling, few nuclei and long growth, and therefore coarse grains. We get fine grains with fast cooling or inoculants.
- **“Grain boundaries are weak spots, so coarse grains are better.”** At room temperature the boundaries stop dislocations and increase strength and toughness (Hall-Petch). Coarse grains are more favourable only for creep at high temperature.

## Povzetek

- Solidification takes place in two steps: nucleation (formation of nuclei) and growth of crystal grains.
- In a nucleus the volume saving $\Delta G_v$ and the cost of the surface $\gamma$ compete; a nucleus is stable if $r > r_{cr} = \dfrac{2\gamma\,T_m}{\Delta H_f\,\Delta T}$.
- Greater undercooling means a smaller $r_{cr}$, and the barrier $\Delta G_{cr}$ falls with $1/\Delta T^2$.
- Heterogeneous nucleation (mould wall, inoculants) lowers the barrier by a factor of $S(\theta)$, so castings need only a few kelvins of undercooling.
- Grains grow as dendrites until they collide; grain boundaries remain between them.
- An ingot has a chill zone, a columnar zone and a central equiaxed zone.
- Fine grains (fast cooling, inoculants) increase the yield strength: $\sigma_y = \sigma_0 + k\,d^{-1/2}$; we measure the size with $\bar{l} = L/(N\,M)$.

## Za izpit

You must be able to explain:
- the definitions of undercooling, a stable nucleus, the critical radius $r_{cr}$ and the energy barrier $\Delta G_{cr}$;
- the expression $\Delta G(r) = -\tfrac{4}{3}\pi r^3\,\Delta G_v + 4\pi r^2\,\gamma$ with the meaning of both terms, and the derivation of $r_{cr}$ and $\Delta G_{cr}$ from it;
- the driving force $\Delta G_v = \dfrac{\Delta H_f\,\Delta T}{T_m}$ with the assumption under which it holds, and the dependences $r_{cr} \propto 1/\Delta T$ and $\Delta G_{cr} \propto 1/\Delta T^2$;
- the difference between homogeneous and heterogeneous nucleation, the factor $S(\theta)$ with its two limiting cases, and why the cap keeps the same $r_{cr}$;
- the formation of dendrites and segregation, and the three zones of an ingot cross-section with the cause of each;
- the Hall-Petch relation, the linear intercept method and ways of reducing the grain size.

### Task 1

The data for aluminium are $T_m = 933\,\mathrm{K}$, $\Delta H_f = 1.07 \cdot 10^{9}\,\mathrm{J/m^3}$ and $\gamma = 0.093\,\mathrm{J/m^2}$. In a very pure melt homogeneous nucleation starts at an undercooling of $130\,\mathrm{K}$. (a) Calculate the critical radius and the energy barrier at this undercooling. (b) We add to the melt an inoculant on which a nucleus has a wetting angle of $15^\circ$. Assume that nucleation starts when the barrier is the same as in case (a). At what undercooling does solidification on the inoculant start? (c) What is the critical radius at the undercooling from (b), and what does this tell us about the smallest useful size of the inoculant particles?

**Rešitev:**

1. Driving force at $130\,\mathrm{K}$: $\Delta G_v = \dfrac{1.07 \cdot 10^{9} \cdot 130}{933} \approx 1.491 \cdot 10^{8}\,\mathrm{J/m^3}$.
2. Critical radius: $r_{cr} = \dfrac{2 \cdot 0.093}{1.491 \cdot 10^{8}} \approx 1.25 \cdot 10^{-9}\,\mathrm{m}$, which is $1.25\,\mathrm{nm}$.
3. Homogeneous barrier: $\Delta G_{cr} = \dfrac{16\pi \cdot 0.093^3}{3 \cdot (1.491 \cdot 10^{8})^2} \approx 6.06 \cdot 10^{-19}\,\mathrm{J}$.
4. Shape factor of the cap: $\cos 15^\circ \approx 0.96593$, so $S = \dfrac{2.96593 \cdot 0.03407^2}{4} \approx 8.61 \cdot 10^{-4}$.
5. The barrier is proportional to $1/\Delta T^2$. We write $\Delta G_{cr} = \dfrac{K}{\Delta T^2}$, where $K = \dfrac{16\pi\gamma^3 T_m^2}{3\,\Delta H_f^2}$. The condition for the inoculant is $S\,\dfrac{K}{\Delta T_{het}^2} = \dfrac{K}{\Delta T_{hom}^2}$, from which it follows that $\Delta T_{het} = \Delta T_{hom}\sqrt{S}$.
6. Numerically: $\sqrt{8.61 \cdot 10^{-4}} \approx 0.02934$, so $\Delta T_{het} \approx 130\,\mathrm{K} \cdot 0.02934 \approx 3.81\,\mathrm{K}$.
7. The critical radius is inversely proportional to the undercooling: $r_{kr,het} = \dfrac{r_{cr}}{\sqrt{S}} \approx \dfrac{1.248\,\mathrm{nm}}{0.02934} \approx 42.5\,\mathrm{nm}$.
8. Answer: (a) $r_{cr} \approx 1.25\,\mathrm{nm}$ and $\Delta G_{cr} \approx 6.06 \cdot 10^{-19}\,\mathrm{J}$. (b) On the inoculant solidification starts at an undercooling of just approximately $3.8\,\mathrm{K}$ instead of $130\,\mathrm{K}$. (c) The cap then has a radius of curvature of about $43\,\mathrm{nm}$. The diameter of its rim on the substrate is $2\,r_{kr,het}\sin\theta \approx 22\,\mathrm{nm}$, so the flat face of an inoculant particle must be at least this large. Particles with smaller faces are not effective at this undercooling.

### Task 2

Derive the expressions for the critical radius $r_{cr}$ and the energy barrier $\Delta G_{cr}$ of a spherical nucleus in homogeneous nucleation. Justify that $r_{cr}$ is a maximum, and show that the barrier equals one third of the surface energy of the critical nucleus. Also justify why a melt cannot solidify exactly at the melting point.

**Rešitev:**

1. Starting point: $\Delta G(r) = -\tfrac{4}{3}\pi r^3\,\Delta G_v + 4\pi r^2\,\gamma$. The first term is the saving due to the volume of the solid phase, the second is the cost of the new solid–melt interface. Below the melting point $\Delta G_v > 0$.
2. We set the derivative equal to zero: $\dfrac{d\,\Delta G}{dr} = -4\pi r^2\,\Delta G_v + 8\pi r\,\gamma = 0$. The solution $r = 0$ is not of interest; the other is $r_{cr} = \dfrac{2\gamma}{\Delta G_v}$.
3. Second derivative: $\dfrac{d^2\Delta G}{dr^2} = -8\pi r\,\Delta G_v + 8\pi\gamma$. At $r = r_{cr}$ this is $-16\pi\gamma + 8\pi\gamma = -8\pi\gamma < 0$, so there is a maximum there. The equilibrium is unstable: a smaller cluster dissolves, a larger one grows.
4. We substitute $r_{cr}$ into $\Delta G(r)$: $\Delta G_{cr} = -\tfrac{4}{3}\pi\,\dfrac{8\gamma^3}{\Delta G_v^3}\,\Delta G_v + 4\pi\,\dfrac{4\gamma^2}{\Delta G_v^2}\,\gamma = \dfrac{16\pi\gamma^3}{\Delta G_v^2}\left(1 - \dfrac{2}{3}\right) = \dfrac{16\pi\gamma^3}{3\,\Delta G_v^2}$.
5. The surface energy of the critical nucleus is $4\pi r_{cr}^2\,\gamma = \dfrac{16\pi\gamma^3}{\Delta G_v^2}$. The barrier is exactly one third of this value: $\Delta G_{cr} = \tfrac{1}{3} \cdot 4\pi r_{cr}^2\,\gamma$. So at $r_{cr}$ the volume term covers two thirds of the cost of the surface.
6. With $\Delta G_v = \dfrac{\Delta H_f\,\Delta T}{T_m}$ we get $r_{cr} = \dfrac{2\gamma\,T_m}{\Delta H_f\,\Delta T}$ and $\Delta G_{cr} = \dfrac{16\pi\gamma^3 T_m^2}{3\,\Delta H_f^2\,\Delta T^2}$. The relation for $\Delta G_v$ holds under the assumption that the latent heat of fusion and the entropy of fusion are constant near the melting point.
7. At the melting point $\Delta T = 0$, so $\Delta G_v = 0$. Only the positive surface term remains in $\Delta G(r)$, and it only increases with $r$. The radius $r_{cr}$ and the barrier $\Delta G_{cr}$ are infinite, so no cluster is stable. Solidification starts only at a finite undercooling.

### Task 3

Two samples of the same copper alloy have mean grain diameters $100\,\mu\mathrm{m}$ and $25\,\mu\mathrm{m}$ and yield strengths $60\,\mathrm{MPa}$ and $90\,\mathrm{MPa}$. (a) Determine the constants $\sigma_0$ and $k$ in the Hall-Petch relation. (b) What grain diameter do you need for a yield strength of $120\,\mathrm{MPa}$? (c) How many intersections with grain boundaries do you expect for such a sample on a line of length $100\,\mathrm{mm}$ on a micrograph with magnification $500\times$, if you take $d \approx \bar{l}$? (d) Justify whether the yield strength doubles if you reduce the grain diameter to a quarter.

**Rešitev:**

1. Diameters in millimetres: $d_1 = 0.1\,\mathrm{mm}$ and $d_2 = 0.025\,\mathrm{mm}$. Since $d_2 = d_1/4$, we have $d_2^{-1/2} = 2\,d_1^{-1/2}$. Numerically: $d_1^{-1/2} \approx 3.162\,\mathrm{mm^{-1/2}}$ and $d_2^{-1/2} \approx 6.325\,\mathrm{mm^{-1/2}}$.
2. We write the equations $60 = \sigma_0 + k\,d_1^{-1/2}$ and $90 = \sigma_0 + 2k\,d_1^{-1/2}$. Subtracting gives $k\,d_1^{-1/2} = 30\,\mathrm{MPa}$.
3. The constant $k$: $k = \dfrac{30}{3.162} \approx 9.49\,\mathrm{MPa\,mm^{1/2}}$.
4. The constant $\sigma_0$: $\sigma_0 = 60 - 30 = 30\,\mathrm{MPa}$.
5. For $120\,\mathrm{MPa}$ we need $k\,d^{-1/2} = 120 - 30 = 90\,\mathrm{MPa}$, which is three times as much as for $d_1$. Hence $d^{-1/2} = 3\,d_1^{-1/2}$ and $d = \dfrac{d_1}{9} = \dfrac{0.1\,\mathrm{mm}}{9} \approx 0.0111\,\mathrm{mm}$, which is $11.1\,\mu\mathrm{m}$.
6. From $\bar{l} = \dfrac{L}{N\,M}$ we express $N = \dfrac{L}{\bar{l}\,M} = \dfrac{100\,\mathrm{mm} \cdot 9}{0.1\,\mathrm{mm} \cdot 500} = 18$.
7. A $d$ four times smaller doubles only the term $k\,d^{-1/2}$; the constant term $\sigma_0$ remains. For our samples the yield strength rises from $60$ to $90\,\mathrm{MPa}$, that is, by half. It would double only if $\sigma_0 = 0$.
8. Answer: (a) $\sigma_0 = 30\,\mathrm{MPa}$ and $k \approx 9.49\,\mathrm{MPa\,mm^{1/2}}$. (b) The required grain diameter is approximately $11\,\mu\mathrm{m}$. (c) The line crosses $18$ boundaries. (d) No, only the contribution of the grain boundaries doubles, not the whole yield strength.

## Drugače: Z analogijo

Imagine an empty landscape into which settlers are arriving. A single family cannot hold out: defending the borders of its plot is too much work, and sooner or later it leaves. A settlement survives only when it is large enough for the common harvest to outweigh the cost of the borders. That is the critical radius.

Settlements are born most easily along rivers and roads, where part of the infrastructure is already in place. That is heterogeneous nucleation on the mould wall and on inoculants. Each settlement expands until it reaches its neighbour's territory. There a municipal border forms, and in a metal a grain boundary.

If settlers arrive in many places at once, there are many municipalities and they are small. If only a few groups arrive and they have enough time, we get a few large municipalities. The first picture is a rapidly cooled casting with fine grains, the second a slowly cooled one with coarse grains.

The limit of the analogy: atoms do not choose a place. A nucleus forms by chance and survives only if by chance it exceeds $r_{cr}$. Each grain also has its own crystal lattice direction, which municipalities do not have.

## Drugače: Bolj natančno

**The driving force.** Per unit volume $\Delta G_v = \Delta H_f - T\,\Delta S_f$. At the melting point $\Delta G_v = 0$, so $\Delta S_f = \Delta H_f / T_m$. Assuming that $\Delta H_f$ and $\Delta S_f$ are constant near the melting point, it follows that $\Delta G_v = \Delta H_f (T_m - T)/T_m = \Delta H_f\,\Delta T / T_m$.

**The peak of the curve.** In the literature the critical radius and the barrier are often denoted by $r^*$ and $\Delta G^*$. From $\dfrac{d\,\Delta G}{dr} = -4\pi r^2\,\Delta G_v + 8\pi r\,\gamma = 0$ it follows that $r_{cr} = 2\gamma/\Delta G_v$. When we substitute it into $\Delta G(r)$, we get $\Delta G_{cr} = \dfrac{16\pi\gamma^3}{3\,\Delta G_v^2} = \dfrac{16\pi\gamma^3 T_m^2}{3\,\Delta H_f^2\,\Delta T^2}$.

**Nucleation rate.** The number of nuclei per unit volume and time is proportional to $\exp(-\Delta G_{cr}/k_B T)$ ($k_B = 1.381 \cdot 10^{-23}\,\mathrm{J/K}$ is the Boltzmann constant), multiplied by a factor for the diffusion of atoms to the nucleus. For copper at $\Delta T = 236\,\mathrm{K}$ we have $\Delta G_{cr}/k_B T \approx 91$. Because the barrier is in the exponent and falls with $1/\Delta T^2$, the nucleation rate changes by many orders of magnitude within a narrow interval of undercooling. That is why the onset of homogeneous nucleation is sharp. At very large undercooling diffusion begins to lag behind, so the rate falls again.

**The cap.** From the balance of surface tensions at the junction of the three phases we get Young's equation $\gamma_{FT} = \gamma_{FK} + \gamma_{KT}\cos\theta$ (F mould, K nucleus, T melt). The curvature of the cap is the same as for a free nucleus, so it has the same $r_{cr}$. The volume of the cap is only a fraction $S(\theta)$ of the volume of the sphere, and the same fraction applies to the barrier. Limiting cases: for $\theta = 180^\circ$ we have $S = 1$ (the substrate does not help), and for $\theta \to 0$ we have $S \to 0$ (the substrate is like a crystal that has already grown).

## Preveri se

? In an aluminium melt a cluster of solid atoms forms with a radius slightly larger than the critical $r_{cr}$. What is most likely to happen to it?
- It dissolves because it is still too small for the solid phase.
~ This is true for clusters with $r < r_{cr}$. Above $r_{cr}$ growth decreases $\Delta G$.
+ It keeps growing because every additional atom lowers the free energy.
- It stays the same size because it is in equilibrium with the melt.
~ At $r_{cr}$ the equilibrium is unstable, like a ball on top of a hill. Even a slightly larger cluster “rolls” into growth.
> For $r > r_{cr}$ the curve $\Delta G(r)$ falls, so growth is energetically favourable: the cluster is a stable nucleus.

? Put the zones of an ingot cross-section in order from the mould wall towards the centre.
- columnar – chill – central equiaxed
~ Columnar grains grow from the grains at the wall, so they cannot be first. At the cold wall there are fine grains first.
+ chill – columnar – central equiaxed
- central equiaxed – columnar – chill
~ This is the order from the centre towards the wall, the reverse of what is asked.
> Many nuclei form at the cold wall (chill zone), then grains grow against the heat flow (columnar zone), and in the centre equiaxed grains form from nuclei and broken-off dendrites.

? What happens to the grain size if we cast the same alloy in a permanent steel mould instead of a sand mould?
- The grains are larger because metal carries heat away faster and the nuclei grow faster.
~ Faster heat removal means above all greater undercooling and more nuclei, not faster growth of an individual grain into a larger one.
- The grain size does not change because it depends only on the composition of the alloy.
~ Composition has an influence, but for the same composition the cooling rate decides.
+ The grains are finer because the undercooling is greater and there are more nuclei.
> A steel mould carries heat away quickly, the undercooling is greater, $r_{cr}$ and $\Delta G_{cr}$ are smaller, there are more nuclei and the grains are finer.

? At an undercooling of $100\,\mathrm{K}$ the critical radius of a nucleus is $2\,\mathrm{nm}$. What is it at an undercooling of $200\,\mathrm{K}$?
- $4\,\mathrm{nm}$
~ This would be true if $r_{cr}$ were proportional to $\Delta T$. The undercooling is in the denominator.
- $0.5\,\mathrm{nm}$
~ It is the barrier $\Delta G_{cr}$ that falls with the square of $\Delta T$, not the radius.
+ $1\,\mathrm{nm}$
> $r_{cr} = \dfrac{2\gamma\,T_m}{\Delta H_f\,\Delta T}$ is inversely proportional to $\Delta T$: twice the undercooling gives half the radius.

? On a micrograph at magnification $100\times$, a line of length $50\,\mathrm{mm}$ crosses a total of $20$ grain boundaries. What is the mean intercept length $\bar{l}$?
- $2.5\,\mathrm{mm}$
~ This is the distance in the image. As with a map, you must divide it by the scale (the magnification).
+ $25\,\mu\mathrm{m}$
- $250\,\mu\mathrm{m}$
~ You get this if you divide by $10$ instead of $100$. A magnification of $100\times$ means dividing by $100$.
> $\bar{l} = \dfrac{50\,\mathrm{mm}}{20 \cdot 100} = 0.025\,\mathrm{mm} = 25\,\mu\mathrm{m}$.

:::simboli
\Delta G | change in Gibbs free energy when a nucleus forms | \Delta G = -\tfrac{4}{3}\pi r^3\,\Delta G_v + 4\pi r^2\,\gamma | J
r | radius of the cluster (nucleus) | | m
\Delta G_v | free energy saving per unit volume | \Delta G_v = \dfrac{\Delta H_f\,\Delta T}{T_m} | J/m^3 | driving force of solidification
\gamma | interfacial energy of the solid–melt interface | | J/m^2
\Delta H_f | latent heat of fusion per unit volume | | J/m^3
\Delta T | undercooling | \Delta T = T_m - T | K
T_m | melting point | | K
r_{cr} | critical radius of the nucleus | r_{cr} = \dfrac{2\gamma}{\Delta G_v} | m
\Delta G_{cr} | energy barrier to homogeneous nucleation | \Delta G_{cr} = \dfrac{16\pi\gamma^3}{3\,\Delta G_v^2} | J
\Delta G_{het} | energy barrier to heterogeneous nucleation | \Delta G_{het} = S\,\Delta G_{cr} | J
S | shape factor of the cap | S = \dfrac{(2+\cos\theta)(1-\cos\theta)^2}{4} | – | between $0$ and $1$
\theta | wetting angle | | ° | angle between the cap and the substrate
\pi | the number pi | |
\sigma_y | yield strength | \sigma_y = \sigma_0 + k\,d^{-1/2} | MPa
\sigma_0 | yield strength for very coarse grains | | MPa | material constant
k | Hall-Petch constant | | MPa\,mm^{1/2}
d | mean grain diameter | | mm | here $d \approx \bar{l}$
\bar{l} | mean intercept length | \bar{l} = \dfrac{L}{N\,M} | mm
L | length of the line in the image | | mm
N | number of intersections with grain boundaries | | –
M | magnification | | –
:::
