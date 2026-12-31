---
izvirnik: 9a63c172a4c2
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In $1842$ a passenger train was derailed near Versailles; the cause was a broken locomotive axle. The axles had been sized so that the stress in them was well below the yield strength, yet they still broke, and after years of faultless service. In the second half of the 19th century the German railway engineer August Wöhler therefore tested axles by rotating them under load, as in service, and showed that what decides whether they fracture is the **number of repetitions** of the stress. Today the same problem is being solved for wind turbines: in $20$ years a blade and a tower experience several hundred million load cycles. In the steam boilers of power stations another slow phenomenon threatens, **creep**: a higher steam temperature means better efficiency and lower $\mathrm{CO_2}$ emissions, but at that temperature the tubes slowly stretch.

## Razlaga

### Where the simple picture fails

From the yield criteria you know how to calculate whether a part deforms plastically under load. The tempting conclusion is: *if the stress is below the yield strength, the part deforms only elastically and lasts for any length of time.* This holds only for a **static** load at **room** temperature. It fails in two ways:

- **Fatigue.** The stress is repeated (rotation, vibration, gusts of wind). At microscopic defects on the surface a crack gradually opens and grows a little with every cycle. The part breaks at a stress well below the yield strength.
- **Creep.** The stress is constant, but the temperature is high. Atoms and dislocations move with the help of diffusion, so the strain increases with time even though the load does not change.

So the answer depends on **how many times** and **for how long at what temperature** the stress acts.

### Describing a cyclic load

**Definition.** For a load that oscillates between $\sigma_{max}$ and $\sigma_{min}$, the **mean stress** is $\sigma_m = \frac{\sigma_{max} + \sigma_{min}}{2}$, the **stress amplitude** is $\sigma_a = \frac{\sigma_{max} - \sigma_{min}}{2}$ and the **stress ratio** is $R = \sigma_{min}/\sigma_{max}$. A fully reversed load ($\sigma_m = 0$) has $R = -1$, a pulsating load ($\sigma_{min} = 0$) has $R = 0$. A rotating axle under constant bending has $R = -1$: during one revolution every point of the surface goes from tension to compression.

### The Wöhler curve

We load test specimens with different amplitudes and count the cycles to fracture $N$. We plot $\sigma_a$ against $\log N$:

:::risba graf
opis: The Wöhler curve. The vertical axis is the stress amplitude σa, the horizontal axis is log N, marked 10³, 10⁵ and 10⁷. The curve falls from 10³ cycles onwards and between 10⁶ and 10⁷ cycles levels off into a horizontal line at the height of the fatigue limit σD.
x: 3 .. 8 | 1 | log N
y: 0 .. 10 | 2 | σ_a
oznake: ne
mreža: ne
oznakax: 3 | 10^3
oznakax: 5 | 10^5
oznakax: 7 | 10^7
oznakay: 4 | σ_D
črta: 3; 4 -> 6,5; 4 | črtkano siva
f: 4*(9/4)^((13/2 - x)*2/7) | modra | 3 .. 6,5
črta: 6,5; 4 -> 8; 4 | modra debelo
:::

The curve falls and for steels turns into a horizontal line at about $N_D \approx 10^6$ to $10^7$ cycles. The stress $\sigma_D$ is the **fatigue limit**: below it, steel does not crack in a test even after $10^7$ or more cycles. For structural steels it is approximately $\sigma_D \approx 0.5\,R_m$ ($R_m$ is the tensile strength). Aluminium alloys have no distinct limit: the curve keeps falling, so for them we state the strength at a chosen number of cycles (e.g. $5 \cdot 10^8$).

Above $\sigma_D$ we often replace the curve by a straight line in a log-log plot:

$$N = N_D\left(\frac{\sigma_D}{\sigma_a}\right)^k \quad \text{for } \sigma_a > \sigma_D.$$

The exponent $k$ (the gradient) is about $5$ to $15$ for steels. Because it is large, even a small increase in amplitude shortens the life considerably.

:::premisli
For $k = 8$ we increase the amplitude by $10\,\%$. Is the life shortened by $10\,\%$, by half or by even more? Why?
---
By more than half: $N$ is multiplied by $1.1^{-8} \approx 0.47$. The number of cycles depends on the eighth power of the amplitude, so in fatigue stress is “expensive”; this is why engineers are so careful to remove notches, which raise the stress locally.
:::

**Effect of the mean stress.** A tensile mean stress opens the crack and reduces the permissible amplitude. **The Goodman line** connects $\sigma_N$ (the fatigue limit at $R = -1$) and the tensile strength $R_m$:

$$\frac{\sigma_a}{\sigma_N} + \frac{\sigma_m}{R_m} = \frac{1}{n},$$

where $n$ is the safety factor. For $n = 1$ the limiting states lie on the line. A compressive mean stress closes cracks; its favourable effect is usually not taken into account in the calculation.

**Cumulative damage.** A real load has various amplitudes. **The Palmgren-Miner rule** assumes that $n_i$ cycles with an amplitude at which there are $N_i$ cycles to fracture use up the fraction $n_i/N_i$ of the life. The damage is

$$D = \sum_i \frac{n_i}{N_i},$$

and fracture is expected at $D = 1$. The rule does not take the order of the loads into account and is therefore approximate; in tests the measured values of $D$ at fracture are between about $0.3$ and $3$.

### Creep

At temperatures above approximately $0.4\,T_t$ ($T_t$ is the melting point in kelvins) a metal stretches with time under constant stress. For steel with a melting point of about $1800\,\mathrm{K}$ this is already above about $450\,^\circ\mathrm{C}$. The **creep curve** (strain against time) has three stages:

- **primary**: the creep rate falls because the material is hardening;
- **secondary** (steady-state): the rate $\dot\varepsilon_s$ is constant, hardening and recovery are in balance; this stage lasts the longest;
- **tertiary**: voids form in the material, the cross-section narrows, and the rate increases until fracture.

The steady-state creep rate is described by **Norton's law** with an Arrhenius term:

$$\dot\varepsilon_s = B\,\sigma^m\,e^{-Q/(R_p T)},$$

where $m$ is the stress exponent (about $3$ to $8$ for metals), $Q$ the activation energy, $R_p$ the gas constant and $T$ the absolute temperature. A temperature just a few tens of kelvins higher increases the rate by a large factor.

To estimate the time to rupture from short tests at a higher temperature we use the **Larson-Miller parameter**:

$$P_{LM} = T\left(C + \log t_r\right),$$

where $T$ is in kelvins, $t_r$ is the time to rupture in hours and $C \approx 20$. At a given stress $P_{LM}$ is approximately constant for a material, so a shorter time at a higher temperature can be converted into a longer time at a lower one.

:::premisli
A bolt in a flange of a steam pipeline is tightened with a preload at $550\,^\circ\mathrm{C}$, and the distance between the flanges does not change. What happens to the force in the bolt after a few years, and why?
---
The force drops. The total extension of the bolt is constant, but creep converts part of the elastic extension into a permanent one; the elastic part, which provides the force, decreases. This is called **stress relaxation**; that is why bolts in power stations are retightened during regular inspections.
:::

## Rešeni primeri

### Example 1 (easier)

The Wöhler line of a steel shaft has $\sigma_D = 240\,\mathrm{MPa}$, $N_D = 2 \cdot 10^6$ and $k = 8$. How many cycles does the shaft withstand at an amplitude of $300\,\mathrm{MPa}$, and how many at $200\,\mathrm{MPa}$?

**Podatki:** $\sigma_D = 240\,\mathrm{MPa}$, $N_D = 2 \cdot 10^6$, $k = 8$, $\sigma_{a1} = 300\,\mathrm{MPa}$, $\sigma_{a2} = 200\,\mathrm{MPa}$
**Iščemo:** $N_1$ and $N_2$

:::formula
$N = N_D\left(\dfrac{\sigma_D}{\sigma_a}\right)^k$ for $\sigma_a > \sigma_D$
:::

**Rešitev:**

1. $\sigma_{a1} = 300\,\mathrm{MPa} > \sigma_D$, so the line applies. The ratio: $240/300 = 0.8$.
2. $0.8^8 \approx 0.168$, so $N_1 = 2 \cdot 10^6 \cdot 0.168 \approx 3.4 \cdot 10^5$ cycles.
3. $\sigma_{a2} = 200\,\mathrm{MPa} < \sigma_D$: the amplitude is below the fatigue limit.
4. Answer: at $300\,\mathrm{MPa}$ the shaft withstands about $3.4 \cdot 10^5$ cycles, while at $200\,\mathrm{MPa}$ it has an infinite life (if there are no notches, corrosion or higher loads in between).

### Example 2

A bolt in the tower flange of a wind turbine is preloaded; because of the wind the stress in it oscillates between $50\,\mathrm{MPa}$ and $250\,\mathrm{MPa}$. The material has $R_m = 600\,\mathrm{MPa}$ and a fatigue limit under fully reversed load of $\sigma_N = 270\,\mathrm{MPa}$. What is the safety factor against fatigue according to Goodman?

**Podatki:** $\sigma_{min} = 50\,\mathrm{MPa}$, $\sigma_{max} = 250\,\mathrm{MPa}$, $R_m = 600\,\mathrm{MPa}$, $\sigma_N = 270\,\mathrm{MPa}$
**Iščemo:** the safety factor $n$

:::formula
$\sigma_m = \dfrac{\sigma_{max} + \sigma_{min}}{2}$, $\sigma_a = \dfrac{\sigma_{max} - \sigma_{min}}{2}$, $\dfrac{\sigma_a}{\sigma_N} + \dfrac{\sigma_m}{R_m} = \dfrac{1}{n}$
:::

**Rešitev:**

1. $\sigma_m = (250 + 50)/2\,\mathrm{MPa} = 150\,\mathrm{MPa}$; $\sigma_a = (250 - 50)/2\,\mathrm{MPa} = 100\,\mathrm{MPa}$.
2. $\frac{1}{n} = 100/270 + 150/600 \approx 0.370 + 0.250 = 0.620$.
3. $n = 1/0.620 \approx 1.61$.
4. Another point of view: if $\sigma_m = 150\,\mathrm{MPa}$ remained constant (as set by the preload), the limiting amplitude would be $270 \cdot (1 - 150/600)\,\mathrm{MPa} = 202.5\,\mathrm{MPa}$, twice the actual one. The factor $1.61$ is smaller because the Goodman equation with $1/n$ assumes that $\sigma_a$ and $\sigma_m$ increase by the same factor. Which check is the right one depends on how the load really increases.
5. Answer: the safety factor is about $1.6$. Without taking the mean stress into account we would get the wrong value $270/100 = 2.7$.

### Example 3 (harder)

A welded joint in the tower of a wind turbine has the Wöhler line from Example 1. From measurements over one year the load was sorted into blocks: $1000$ cycles with an amplitude of $350\,\mathrm{MPa}$, $10\,000$ cycles at $300\,\mathrm{MPa}$, $50\,000$ cycles at $260\,\mathrm{MPa}$ and $10^6$ cycles at $200\,\mathrm{MPa}$. What is the annual damage according to Miner's rule and what is the expected life? Would the design be safe if the tower had to last $20$ years and the damage were required to be at most $D = 0.5$?

**Podatki:** $\sigma_D = 240\,\mathrm{MPa}$, $N_D = 2 \cdot 10^6$, $k = 8$; per year $n_1 = 1000$ at $350\,\mathrm{MPa}$, $n_2 = 10\,000$ at $300\,\mathrm{MPa}$, $n_3 = 50\,000$ at $260\,\mathrm{MPa}$, $n_4 = 10^6$ at $200\,\mathrm{MPa}$; requirement $20$ years with $D \le 0.5$
**Iščemo:** the annual damage $D_l$, the life $t$, whether the requirement is met

:::formula
$N_i = N_D\left(\dfrac{\sigma_D}{\sigma_{ai}}\right)^k$, $D = \sum \dfrac{n_i}{N_i}$
:::

**Rešitev:**

1. $N_1 = 2 \cdot 10^6 \cdot (240/350)^8 \approx 9.78 \cdot 10^4$; fraction $1000/97\,763 \approx 0.0102$.
2. $N_2 \approx 3.36 \cdot 10^5$ (Example 1); fraction $10\,000/335\,544 \approx 0.0298$.
3. $N_3 = 2 \cdot 10^6 \cdot (240/260)^8 \approx 1.05 \cdot 10^6$; fraction $50\,000/1\,054\,225 \approx 0.0474$.
4. The block at $200\,\mathrm{MPa}$ is below $\sigma_D$; according to the basic Miner rule it does not contribute.
5. Annual damage: $D_l \approx 0.0102 + 0.0298 + 0.0474 = 0.0874$.
6. Up to $D = 1$: $t = 1/0.0874 \approx 11.4$ years.
7. In $20$ years the damage would be $20 \cdot 0.0874 \approx 1.75$, while the required $0.5$ is reached after only $0.5/0.0874 \approx 5.7$ years.
8. Answer: the annual damage is about $0.087$ and the expected life about $11$ years; the joint does not meet the requirement ($20$ years with $D \le 0.5$). Since cycles below $\sigma_D$ are also harmful once a crack is present, the estimate is even dangerously optimistic. The solution is a larger cross-section or a better weld shape that reduces the amplitudes.

### Example 4: your turn

For the steel of a steam pipeline at its operating stress $P_{LM} = 2.1 \cdot 10^4$ (with $T$ in kelvins, $t_r$ in hours, $C = 20$). What is the time to rupture at $823\,\mathrm{K}$ ($550\,^\circ\mathrm{C}$) and what is it at $873\,\mathrm{K}$ ($600\,^\circ\mathrm{C}$)?

**Podatki:** $P_{LM} = 2.1 \cdot 10^4$, $C = 20$, $T_1 = 823\,\mathrm{K}$, $T_2 = 873\,\mathrm{K}$
**Iščemo:** $t_{r1}$ and $t_{r2}$

:::formula
$P_{LM} = T\left(C + \log t_r\right)$, so $\log t_r = \dfrac{P_{LM}}{T} - C$
:::

**Rešitev:**

1. At $823\,\mathrm{K}$: $\log t_{r1} = 21\,000/823 - 20 \approx 5.516$.
2. $t_{r1} \approx 10^{5.516}\,\mathrm{h} \approx 3.3 \cdot 10^5\,\mathrm{h}$, which is about $37$ years.
3. Do the calculation for $873\,\mathrm{K}$ yourself and compare.

:::premisli
What is $t_{r2}$ and what does the comparison tell us?
---
$\log t_{r2} = 21\,000/873 - 20 \approx 4.055$, so $t_{r2} \approx 1.1 \cdot 10^4\,\mathrm{h}$, approximately $1.3$ years. A temperature $50\,\mathrm{K}$ higher shortens the time to rupture almost thirtyfold; that is why higher steam temperatures require more expensive steels.
:::

## Pogoste napake

- **Below the yield strength it is safe.** This holds only for a static load at a low temperature. Under repeated loading the amplitude relative to $\sigma_D$ decides, and at a high temperature the time does.
- **The amplitude is the difference of the stresses.** The amplitude is **half** of the difference $\sigma_{max} - \sigma_{min}$; the difference is called the stress range.
- **Forgotten mean stress.** A tensile $\sigma_m$ reduces the permissible amplitude (Example 2); a calculation with $\sigma_a/\sigma_N$ alone is too optimistic.
- **Linear dependence of $N$ on the stress.** For $k = 8$ doubling the amplitude does not halve the number of cycles but reduces it by a factor of $2^8 = 256$.
- **Temperature in °C in the Arrhenius term and in the Larson-Miller parameter.** Both relations require the absolute temperature in kelvins.

## Povzetek

- Below the yield strength a part fails by fatigue (repetition) or by creep (high temperature, time).
- $\sigma_m = (\sigma_{max} + \sigma_{min})/2$, $\sigma_a = (\sigma_{max} - \sigma_{min})/2$, $R = \sigma_{min}/\sigma_{max}$.
- The $\sigma_a$–$\log N$ Wöhler curve; steel has $\sigma_D \approx 0.5\,R_m$ at $10^6$ to $10^7$ cycles, aluminium has no such limit; above $\sigma_D$, $N = N_D(\sigma_D/\sigma_a)^k$.
- Goodman: $\sigma_a/\sigma_N + \sigma_m/R_m = 1/n$; Miner: $D = \sum n_i/N_i$, fracture at $D \approx 1$.
- Creep above about $0.4\,T_t$: primary, secondary, tertiary; $\dot\varepsilon_s = B\sigma^m e^{-Q/(R_pT)}$.
- Larson-Miller: $P_{LM} = T(C + \log t_r)$, $C \approx 20$, $T$ in K, $t_r$ in h.

## Za izpit

You must be able to state:

- the definitions of $\sigma_m$, $\sigma_a$, $R$ and the fatigue limit;
- the shape and the explanation of the Wöhler curve, and the difference between steel and aluminium;
- the mechanism of fatigue fracture (crack initiation, growth, final fracture) and the effect of notches and of the surface;
- the Goodman line and the Palmgren-Miner rule with their limitations;
- the three stages of creep, Norton's law with the Arrhenius term, stress relaxation and the Larson-Miller parameter.

### Task 1

At $823\,\mathrm{K}$ and $100\,\mathrm{MPa}$ the measured steady-state creep rate of a steel is $1.0 \cdot 10^{-11}\,\mathrm{s^{-1}}$. The stress exponent is $m = 5$, the activation energy $Q = 280\,\mathrm{kJ/mol}$, $R_p = 8.314\,\mathrm{J/(mol\,K)}$. a) What strain develops in $10^5\,\mathrm{h}$ under these conditions? b) What is the rate at $120\,\mathrm{MPa}$ and $873\,\mathrm{K}$, and what is the strain in the same time? c) What is the highest stress we may permit at $823\,\mathrm{K}$ if the strain in $10^5\,\mathrm{h}$ may reach at most $1\,\%$? Neglect primary creep.

**Rešitev:**

1. a) $t = 10^5 \cdot 3600\,\mathrm{s} = 3.6 \cdot 10^8\,\mathrm{s}$; $\varepsilon = 1.0 \cdot 10^{-11} \cdot 3.6 \cdot 10^8 = 0.0036$, so $0.36\,\%$.
2. b) Stress factor: $(120/100)^5 = 1.2^5 \approx 2.49$.
3. Temperature factor: $e^{\frac{Q}{R_p}\left(\frac{1}{823} - \frac{1}{873}\right)}$; the exponent is $\frac{280\,000}{8.314} \cdot 6.96 \cdot 10^{-5} \approx 2.34$, the factor $e^{2.34} \approx 10.4$.
4. $\dot\varepsilon_s \approx 1.0 \cdot 10^{-11} \cdot 2.49 \cdot 10.4\,\mathrm{s^{-1}} \approx 2.6 \cdot 10^{-10}\,\mathrm{s^{-1}}$.
5. Strain: $2.6 \cdot 10^{-10} \cdot 3.6 \cdot 10^8 \approx 0.094$, about $9\,\%$: the tube would stretch unacceptably and would probably enter tertiary creep.
6. c) Permissible rate: $0.01/(3.6 \cdot 10^8\,\mathrm{s}) \approx 2.78 \cdot 10^{-11}\,\mathrm{s^{-1}}$.
7. At the same temperature $\dot\varepsilon_s \propto \sigma^5$: $\sigma = 100\,\mathrm{MPa} \cdot (2.78)^{1/5} \approx 123\,\mathrm{MPa}$.
8. Answer: a) $0.36\,\%$; b) about $2.6 \cdot 10^{-10}\,\mathrm{s^{-1}}$ and $9\,\%$; c) at most about $123\,\mathrm{MPa}$. A stress $20\,\%$ higher and a temperature $50\,\mathrm{K}$ higher increase the creep rate by a factor of about $26$.

### Task 2

Describe the course of fatigue fracture from crack initiation to fracture and explain how you recognise it on the fracture surface. Explain why notches, a rough surface and corrosion reduce the fatigue limit. State the assumptions of the Palmgren-Miner rule and explain why the order of the loads is important.

**Rešitev:**

1. Initiation: under repeated loading, slip bands appear in favourably oriented grains at the surface; a microcrack forms at the protruding steps or at a defect (an inclusion, a scratch).
2. Growth: the crack grows perpendicular to the largest tensile stress, by a small step in every cycle. The fracture surface therefore has a smooth region covered with **beach marks** (visible to the naked eye, formed when the load changes) and with microscopic **striations**.
3. Final fracture: when the remaining cross-section can no longer withstand the maximum force, it breaks all at once; this region is coarse, granular or torn in a ductile way.
4. Notches: the stress concentration raises the local amplitude above the nominal one. A rough surface has many micro-notches; corrosion creates pits and a crack forms sooner. That is why we always reduce $\sigma_D$ of a part by surface, size and shape factors.
5. Miner's assumptions: damage adds up linearly, independently of the amplitude and of the order, and cycles below $\sigma_D$ do no harm.
6. Order: a large amplitude at the start creates a crack, which is then enlarged by smaller amplitudes too, even below $\sigma_D$; the reverse order is less harmful. The actual $D$ at fracture can therefore differ considerably from $1$.
7. Answer: fatigue fracture has three phases and a characteristic fracture surface with beach marks; notches, the surface and corrosion speed up crack initiation; Miner's rule is a linear approximation that does not take the order into account.

## Drugače: Uporaba v stroki

**Wind turbines.** Towers, flanges and blades are designed against fatigue using measured wind spectra and Miner's rule (Example 3). Special Wöhler curves apply to blades made of composites.

**Thermal power stations.** Superheater tubes and steam pipelines are designed against creep for $10^5$ to $2 \cdot 10^5$ hours. During inspections the tube diameter is measured and images of the microstructure are used to look for creep voids.

**Aviation.** After the accidents of the Comet aircraft in the 1950s (cracks at the corners of the windows), *fail-safe* design was introduced, from which damage-tolerant design developed in the 1970s: cracks may appear, but they must be found by regular inspections before they become critical.

**Processes for higher strength.** Shot peening and surface rolling create compressive residual stresses, which close cracks and increase $\sigma_D$.

## Drugače: Korak za korakom s številkami

A shaft with $\sigma_D = 240\,\mathrm{MPa}$, $N_D = 2 \cdot 10^6$ and $k = 8$. What happens to its life when we increase the amplitude?

1. $\sigma_a = 250\,\mathrm{MPa}$: $N = 2 \cdot 10^6 \cdot 0.96^8 \approx 1.44 \cdot 10^6$.
2. $\sigma_a = 300\,\mathrm{MPa}$: $N \approx 3.4 \cdot 10^5$ (Example 1).
3. $\sigma_a = 360\,\mathrm{MPa}$: $(240/360)^8 = (2/3)^8 \approx 0.039$, so $N \approx 7.8 \cdot 10^4$.
4. $\sigma_a = 480\,\mathrm{MPa}$, twice $\sigma_D$: $N = 2 \cdot 10^6/256 \approx 7.8 \cdot 10^3$.

The amplitude rose from $250$ to $480\,\mathrm{MPa}$, less than twofold, while the number of cycles fell by a factor of almost 200.

## Preveri se

? Which statement about the fatigue limit is **not** true?
- For steels it is approximately half of the tensile strength.
~ This is an established rule for structural steels, so it is true.
- A rough surface reduces it.
~ Roughness means micro-notches at which a crack forms sooner; the statement is true.
+ All metals have it, aluminium alloys too.
- Below it, steel does not crack in a test even after $10^7$ cycles.
~ This is precisely its definition; the statement is true.
> Aluminium alloys have no distinct fatigue limit; their Wöhler curve keeps falling.

? A stress oscillates between $-40\,\mathrm{MPa}$ and $160\,\mathrm{MPa}$. What is the amplitude?
- $200\,\mathrm{MPa}$
~ That is the range $\sigma_{max} - \sigma_{min}$; the amplitude is half of it.
+ $100\,\mathrm{MPa}$
- $60\,\mathrm{MPa}$
~ That is the mean stress $(160 - 40)/2$, not the amplitude.
> $\sigma_a = (160 - (-40))/2 = 100\,\mathrm{MPa}$, $\sigma_m = 60\,\mathrm{MPa}$.

? The temperature of the superheated steam in a power station is raised, while the stress in the tubes stays the same. What happens?
+ The creep rate increases greatly, the time to rupture becomes shorter.
- The creep rate increases linearly with the temperature in °C.
~ The temperature appears in the exponent (Arrhenius) and in kelvins; the growth is exponential, not linear.
- Creep does not change, because the stress is the same.
~ Creep is a thermally activated process: at the same stress it also depends on the temperature.
> The Arrhenius term $e^{-Q/(R_pT)}$ grows quickly with a higher $T$; as little as $50\,\mathrm{K}$ can mean a rate ten times as high.

? A student calculates the Goodman safety factor for $\sigma_a = 120\,\mathrm{MPa}$, $\sigma_m = 200\,\mathrm{MPa}$, $\sigma_N = 300\,\mathrm{MPa}$, $R_m = 800\,\mathrm{MPa}$. (1) $\sigma_a/\sigma_N = 0.40$. (2) $\sigma_m/R_m = 0.25$. (3) $n = 1/0.40 = 2.5$, because the mean stress does not affect fatigue. Which step is wrong?
- step (1)
~ $120/300 = 0.40$ is correct.
- step (2)
~ $200/800 = 0.25$ is correct.
+ step (3)
> The mean stress must be taken into account: $1/n = 0.40 + 0.25 = 0.65$, $n \approx 1.54$.

? A designer can extend the life of a weld in a wind turbine while keeping the same tower. Which measure has the greatest effect?
- Paint the weld with a thicker layer of paint.
~ Paint protects against corrosion but does not change the stress amplitude; the effect is small.
+ Change the shape of the weld so that the stress concentration is reduced by $20\,\%$.
- Increase the tensile strength of the steel, leaving the shape of the weld as it is.
~ In welds the fatigue strength is almost independent of the strength of the base material; the shape and the defects of the weld decide.
> For $k = 8$ an amplitude $20\,\%$ smaller extends the life by a factor of $0.8^{-8} \approx 6$.

:::simboli
\sigma_{max}, \sigma_{min} | maximum and minimum stress of the cycle | | MPa
\sigma_m | mean stress | \sigma_m = \frac{\sigma_{max} + \sigma_{min}}{2} | MPa
\sigma_a | stress amplitude | \sigma_a = \frac{\sigma_{max} - \sigma_{min}}{2} | MPa
\sigma_{ai} | amplitude in the i-th block | | MPa
\sigma_{a1}, \sigma_{a2} | amplitudes in Example 1 | | MPa
R | stress ratio | R = \frac{\sigma_{min}}{\sigma_{max}} | –
\sigma_D | fatigue limit | | MPa | at $N_D$ cycles
\sigma_N | fatigue limit under fully reversed load | | MPa | $R = -1$
N | number of cycles to fracture | N = N_D\left(\frac{\sigma_D}{\sigma_a}\right)^k | –
N_D | number of cycles at the knee of the Wöhler curve | | –
N_i | cycles to fracture at the amplitude of block i | | –
N_1, N_2 | cycles to fracture in Example 1 | | –
k | gradient of the Wöhler line | | – | 5 to 15 for steels
R_m | tensile strength | | MPa
n | safety factor | | –
n_i | number of cycles in block i | | –
D | fatigue damage | D = \sum \frac{n_i}{N_i} | – | fracture at D of about 1
\dot\varepsilon_s | steady-state creep rate | \dot\varepsilon_s = B\sigma^m e^{-Q/(R_pT)} | s^{-1}
B | material constant for creep | | |
\sigma | stress in creep | | MPa
m | stress exponent of creep | | – | 3 to 8 for metals
Q | activation energy | | J/mol
R_p | universal gas constant | | J/(mol\,K) | 8.314 J/(mol K)
T | absolute temperature | | K
T_t | melting point | | K
P_{LM} | Larson-Miller parameter | P_{LM} = T(C + \log t_r) | K | T in K, t in h
C | Larson-Miller constant | | – | about 20
t_r | time to rupture | | h
t_{r1}, t_{r2} | times to rupture at two temperatures | | h
T_1, T_2 | temperatures in Example 4 | | K
i | index of the load block | | –
e | base of the natural logarithm | | – | about 2.718
:::
