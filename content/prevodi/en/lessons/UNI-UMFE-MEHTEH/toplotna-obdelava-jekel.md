---
izvirnik: 18a8d0a74ae5
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First, a riddle. You cut an iron meteorite, polish it and etch the surface. A network of long metal plates up to a few millimetres wide appears (the Widmanstätten pattern). A kitchen knife, also an iron alloy, shows only grains after the same etching, and you can see them only under a microscope. Besides iron, the meteorite contains nickel and the knife contains carbon. But the difference in the pattern does not come from the other element. What was different when they formed? Hint: the meteorite is a piece of the metallic core of an asteroid, which was surrounded by a thick mantle of rock.

Try to answer before you read on.

The mantle of rock acted like a blanket. The core cooled by about ten degrees per million years, so the atoms had enough time for diffusion and the plates grew large. The knife cooled in the factory in a few minutes or seconds.

The same idea applies to steel on Earth. Take two identical knives from the same bar and heat them to $820\,^\circ\mathrm{C}$. Plunge the first into water and leave the second in the furnace to cool overnight. The first is so hard that a file will not cut it, but it cracks when dropped on tiles. The second can be filed like a soft piece of iron. The composition is the same; only the path of temperature through time differs. This is exactly what **heat treatment** is: planned heating, holding and cooling, with which we set hardness, strength and toughness.

## Razlaga

Everything starts in the iron–carbon phase diagram, so let us first review it briefly.

**Phases of steel.** Steel is an alloy of iron with up to $2.11\,\%$ carbon. Above the line $A_3$, which depends on the carbon content, hypoeutectoid steel is entirely **austenite** (γ, FCC lattice), which dissolves a lot of carbon. Below $A_1 = 727\,^\circ\mathrm{C}$, **ferrite** (α, BCC, dissolves at most $0.022\,\%$ C) and hard **cementite** $\mathrm{Fe_3C}$ are in equilibrium. At $0.77\,\%$ C (eutectoid steel) austenite turns entirely into **pearlite**: thin alternating layers of ferrite and cementite. Steel with less carbon is **hypoeutectoid**, steel with more is **hypereutectoid**.

*Hitri test:* what do you see under the microscope in steel with $0.45\,\%$ C after slow cooling? (Ferrite and pearlite.)

**Cooling is a race against time.** When austenite changes into ferrite below $A_1$, carbon has to leave it and go into cementite. This happens by **diffusion**: carbon atoms jump from one interstitial site to the next, and they need time to do so. Slow cooling produces coarse pearlite, which is soft. With faster cooling the pearlite layers are thinner and the steel is harder.

With very fast cooling the carbon has no time to leave. The FCC lattice flips into a body-centred lattice in a sudden shear movement, and the carbon stays trapped. The lattice stretches in one direction and becomes **tetragonal**. This supersaturated, highly strained structure is **martensite**. The trapped carbon atoms and the stresses hinder the movement of dislocations, so martensite is very hard and brittle.

*Hitri test:* does the composition change when martensite forms? (No. The carbon stays where it was in the austenite.)

:::premisli
You heat a piece of almost pure iron with $0.05\,\%$ C above $A_3$ and plunge it into water. Predict: will it become as hard as a knife made of steel with $0.8\,\%$ C?
---
No. The hardness of martensite increases with carbon content: where there are no trapped carbon atoms, the lattice is not strained either. Steel hardens noticeably only from about $0.3\,\%$ C upwards. That is why the surface of low-carbon steels is enriched with carbon before hardening (carburising).
:::

**Hardening.** The process has three steps:

1. *Heating to the hardening temperature.* Hypoeutectoid steel is heated above $A_3$, hypereutectoid steel above $A_1$, both by $30$ to $50\,^\circ\mathrm{C}$:

$$T_\mathrm{k} = A_3 + (30 \ldots 50)\,^\circ\mathrm{C}$$

2. *Holding* long enough for the piece to heat through and turn entirely into austenite.
3. *Rapid cooling* (quenching) in water, oil or air.

The piece hardens if it cools faster than the **critical cooling rate** $v_\mathrm{k}$ of that steel. We estimate the average rate as

$$v = \frac{\Delta T}{\Delta t}$$

where $\Delta T$ is the drop in temperature and $\Delta t$ is the time in which it happens. Water cools fastest, but it creates large internal stresses, which can make the piece warp or even crack. Alloying elements (Cr, Mn, Mo, Ni) reduce $v_\mathrm{k}$. Such steel hardens even in oil or in air, and also deeper below the surface. This property is called **hardenability**.

*Hitri test:* why do we not harden hypoeutectoid steel from a lower temperature, for example just above $A_1$? (Some of the ferrite would not change into austenite, so soft spots would remain in the piece.)

**Tempering.** Hardened steel is hard, but too brittle to be of use. So straight after hardening we reheat it below $A_1$, hold it and cool it. During this, fine carbides precipitate from the martensite, the stresses are relieved, the hardness drops a little and the toughness increases greatly. The higher the tempering temperature, the softer and tougher the steel:

- *low-temperature tempering* ($150$–$250\,^\circ\mathrm{C}$): tools, blades, bearings, where hardness matters;
- *medium* ($350$–$500\,^\circ\mathrm{C}$): springs;
- *high* ($500$–$650\,^\circ\mathrm{C}$): shafts, gears, bolts.

Hardening followed by high-temperature tempering is called **quenching and tempering**. It gives the best combination of strength and toughness.

:::premisli
Why must the tempering temperature never exceed $A_1$?
---
Above $A_1$ part of the steel would change into austenite again. On cooling, it would form pearlite or new, untempered martensite. In the first case we lose the effect of hardening, in the second we get a brittle piece again.
:::

**Annealing.** In annealing we heat the piece, hold it and cool it **slowly**, usually in the furnace. We obtain a structure close to equilibrium: soft and free of internal stresses. The main types are:

| annealing | temperature | purpose |
|---|---|---|
| normalising | $A_3 + 30$–$50\,^\circ\mathrm{C}$, cooling in air | fine, uniform grains |
| soft annealing | around $A_1$, long holding | spheroidal cementite, easier machining |
| stress relief annealing | $550$–$650\,^\circ\mathrm{C}$ | after welding, casting, rough machining |
| recrystallisation annealing | $550$–$700\,^\circ\mathrm{C}$ | new grains after cold working |

*Hitri test:* a welded beam has large internal stresses after welding. Which type of annealing do you choose? (Stress relief annealing.)

## Rešeni primeri

### Example 1: a gear for a satellite antenna drive

A gear made of steel with $0.45\,\%$ C will turn a satellite's antenna. From the phase diagram you read $A_3 = 780\,^\circ\mathrm{C}$. In which temperature range do we harden it?

**Podatki:** hypoeutectoid steel ($0.45\,\% < 0.77\,\%$ C), $A_3 = 780\,^\circ\mathrm{C}$, addition of $30$ to $50\,^\circ\mathrm{C}$
**Iščemo:** the hardening temperature $T_\mathrm{k}$

:::formula
$T_\mathrm{k} = A_3 + (30 \ldots 50)\,^\circ\mathrm{C}$
:::

**Rešitev:**

1. The steel is hypoeutectoid, so the criterion is the line $A_3$, not $A_1$.
2. Lower limit: $780 + 30 = 810$, so $810\,^\circ\mathrm{C}$.
3. Upper limit: $780 + 50 = 830$, so $830\,^\circ\mathrm{C}$.
4. Answer: we harden the gear from $810$ to $830\,^\circ\mathrm{C}$. At a higher temperature the austenite grains would grow and the steel would be more brittle after hardening.

### Example 2: water or oil?

A pin in the mechanism that unfolds the solar panels of a space probe is made of eutectoid steel with a critical cooling rate of $v_\mathrm{k} = 140\,^\circ\mathrm{C/s}$. A measurement shows that the core of the pin cools from $800$ to $500\,^\circ\mathrm{C}$ in $1.5\,\mathrm{s}$ in water and in $6\,\mathrm{s}$ in oil. In which will the pin be hardened right through?

**Podatki:** $v_\mathrm{k} = 140\,^\circ\mathrm{C/s}$, $\Delta T = 800 - 500 = 300\,^\circ\mathrm{C}$, $\Delta t_\mathrm{water} = 1.5\,\mathrm{s}$, $\Delta t_\mathrm{oil} = 6\,\mathrm{s}$
**Iščemo:** the cooling rate $v$ in both media and its comparison with $v_\mathrm{k}$

:::formula
$v = \dfrac{\Delta T}{\Delta t}$; it hardens if $v > v_\mathrm{k}$
:::

**Rešitev:**

1. Water: $v = \dfrac{300\,^\circ\mathrm{C}}{1.5\,\mathrm{s}} = 200\,^\circ\mathrm{C/s}$.
2. Oil: $v = \dfrac{300\,^\circ\mathrm{C}}{6\,\mathrm{s}} = 50\,^\circ\mathrm{C/s}$.
3. Comparison: $200 > 140$, $50 < 140$. In oil the carbon has enough time for diffusion, so pearlite forms in the core.
4. Answer: only the pin cooled in water will be hardened right through. Because of the stresses caused by water, a better choice is an alloy steel with a smaller $v_\mathrm{k}$, which hardens in oil.

### Example 3: how slowly the meteorite cooled

The plates in an iron meteorite grew while the asteroid's core cooled from $700$ to $400\,^\circ\mathrm{C}$ at a rate of approximately $10\,^\circ\mathrm{C}$ per million years. How long did this take? How many times slower is this than the cooling of a piece of steel in air during normalising, about $2\,^\circ\mathrm{C/s}$?

**Podatki:** $\Delta T = 700 - 400 = 300\,^\circ\mathrm{C}$, $v_\mathrm{m} = 10\,^\circ\mathrm{C}$ per $10^6$ years, $v_\mathrm{z} = 2\,^\circ\mathrm{C/s}$, $1\,\mathrm{year} \approx 3.156 \cdot 10^{7}\,\mathrm{s}$
**Iščemo:** the cooling time $\Delta t$ and the ratio of the rates $k$

:::formula
$\Delta t = \dfrac{\Delta T}{v_\mathrm{m}}$ and $k = \dfrac{v_\mathrm{z}}{v_\mathrm{m}}$, both rates in $^\circ\mathrm{C/s}$
:::

**Rešitev:**

1. Time: $\Delta t = \dfrac{300\,^\circ\mathrm{C}}{10\,^\circ\mathrm{C}} \cdot 10^6\,\mathrm{years} = 3 \cdot 10^{7}\,\mathrm{years}$, that is $30$ million years.
2. The rate for the meteorite in the same units as $v_\mathrm{z}$: a million years is $3.156 \cdot 10^{13}\,\mathrm{s}$, so $v_\mathrm{m} = \dfrac{10\,^\circ\mathrm{C}}{3.156 \cdot 10^{13}\,\mathrm{s}} \approx 3.17 \cdot 10^{-13}\,^\circ\mathrm{C/s}$.
3. Ratio: $k = \dfrac{2}{3.17 \cdot 10^{-13}} \approx 6.3 \cdot 10^{12}$.
4. Answer: the cooling took about $30$ million years, which is approximately six trillion times slower than cooling in air. The plates and the space between them consist of kamacite (BCC) and taenite (FCC), the same lattices as ferrite and austenite in steel.

### Example 4: your turn

The blade of a tool for sampling rocks on Mars is made of steel with $0.8\,\%$ C. After hardening it has a hardness of $65\,\mathrm{HRC}$; the required hardness is $59$ to $60\,\mathrm{HRC}$. For one hour of tempering the manufacturer gives: $200\,^\circ\mathrm{C} \to 62\,\mathrm{HRC}$, $300\,^\circ\mathrm{C} \to 57\,\mathrm{HRC}$, $400\,^\circ\mathrm{C} \to 50\,\mathrm{HRC}$. At what temperature do we temper it?

**Podatki:** $T_1 = 200\,^\circ\mathrm{C}$, $H_1 = 62\,\mathrm{HRC}$, $T_2 = 300\,^\circ\mathrm{C}$, $H_2 = 57\,\mathrm{HRC}$, desired hardness $H = 59$ to $60\,\mathrm{HRC}$
**Iščemo:** the tempering temperature $T_\mathrm{p}$

:::formula
Linear interpolation: $T_\mathrm{p} = T_1 + (T_2 - T_1) \cdot \dfrac{H_1 - H}{H_1 - H_2}$
:::

**Rešitev:**

1. The desired hardness lies between $62$ and $57\,\mathrm{HRC}$, so we interpolate between $200$ and $300\,^\circ\mathrm{C}$.
2. For $H = 60\,\mathrm{HRC}$: $T_\mathrm{p} = 200 + 100 \cdot \dfrac{2}{5} = 240$, so $240\,^\circ\mathrm{C}$.
3. Now calculate the temperature for $H = 59\,\mathrm{HRC}$ and choose the tempering temperature.

:::premisli
What is the temperature for $59\,\mathrm{HRC}$, and which one do you choose?
---
$T_\mathrm{p} = 200 + 100 \cdot \dfrac{3}{5} = 260\,^\circ\mathrm{C}$. We temper at the middle of the range, around $250\,^\circ\mathrm{C}$, which is low-temperature tempering, suitable for blades.
:::

## Pogoste napake

These mistakes show up only in use, when the part is already installed:

- **“Harder is always better.”** If you only harden the piece, you get hard but brittle martensite, which cracks on impact. Hardening must always be followed, and at once, by tempering.
- **“Tempering is the same as annealing.”** In tempering we stay below $A_1$ and soften the martensite only partly. Annealing with slow cooling restores the soft equilibrium structure and completely erases the effect of hardening.
- **“It is enough to heat above $A_1$.”** Hypoeutectoid steel between $A_1$ and $A_3$ is still partly ferrite. This does not change into martensite during hardening, so soft spots remain. The criterion is $A_3 + 30$–$50\,^\circ\mathrm{C}$.
- **“Every steel can be hardened.”** Structural steel with $0.15\,\%$ C hardly hardens at all in water, because the martensite has too little carbon. Carburising the surface helps.
- **“The faster the better: always into water.”** Cooling too fast causes warping and cracks. We choose the medium according to $v_\mathrm{k}$: alloy steels are quenched in oil or in air.

## Povzetek

Heat treatment changes the structure of steel, not its composition.

- The rate of cooling from austenite decides: slow cooling gives pearlite (soft), cooling faster than $v_\mathrm{k}$ gives martensite (hard, brittle).
- Hardening: heating to $A_3 + 30$–$50\,^\circ\mathrm{C}$ (hypereutectoid steels $A_1 + 30$–$50\,^\circ\mathrm{C}$), holding, rapid cooling in water, oil or air. Noticeable hardening needs at least about $0.3\,\%$ C.
- Tempering: straight after hardening, below $A_1$; low ($150$–$250\,^\circ\mathrm{C}$) for tools, high ($500$–$650\,^\circ\mathrm{C}$) for machine parts. Hardening followed by high-temperature tempering is quenching and tempering.
- Annealing: heating, holding, slow cooling. Types: normalising, soft annealing, stress relief annealing, recrystallisation annealing.
- Alloying elements reduce $v_\mathrm{k}$ and increase hardenability.

## Za izpit

You must be able to state:

- the definition of heat treatment and why it changes the structure of steel but not its composition;
- how pearlite forms by diffusion of carbon and how martensite forms without diffusion, and why martensite is hard and brittle;
- the three steps of hardening, the hardening temperature for hypoeutectoid and hypereutectoid steels, and the condition $v > v_\mathrm{k}$;
- the purpose of tempering, the three temperature ranges with their uses, the term quenching and tempering, and why we temper below $A_1$;
- the four types of annealing with their temperatures and purpose;
- the effect of carbon on the hardness of martensite and the effect of alloying elements on $v_\mathrm{k}$ and hardenability.

### Task 1

A shaft with a diameter of $40\,\mathrm{mm}$ made of steel with $0.40\,\%$ C has to be quenched and tempered to $32$ to $34\,\mathrm{HRC}$. From the phase diagram, $A_3 = 800\,^\circ\mathrm{C}$ at $0.35\,\%$ C and $780\,^\circ\mathrm{C}$ at $0.45\,\%$ C. Between $800$ and $500\,^\circ\mathrm{C}$ the shaft cools as follows: in water the surface in $1.2\,\mathrm{s}$ and the core in $7.5\,\mathrm{s}$, in oil the surface in $4\,\mathrm{s}$ and the core in $15\,\mathrm{s}$. Two steels are available: an unalloyed steel with $v_\mathrm{k} = 180\,^\circ\mathrm{C/s}$ and a steel alloyed with Cr and Mo, with $v_\mathrm{k} = 15\,^\circ\mathrm{C/s}$ (the same carbon content and approximately the same $A_3$). For the alloy steel the manufacturer gives, for two hours of tempering, $500\,^\circ\mathrm{C} \to 38\,\mathrm{HRC}$ and $600\,^\circ\mathrm{C} \to 30\,\mathrm{HRC}$. (a) Determine the range of the hardening temperature. (b) Which steel and which medium do you choose so that the shaft is hardened right through? (c) Determine the tempering temperature and check whether it is permissible.

**Rešitev:**

1. The steel is hypoeutectoid ($0.40\,\% < 0.77\,\%$ C), so the criterion is $A_3$. Linear interpolation: $A_3 = 800 - 20 \cdot \dfrac{0.40 - 0.35}{0.45 - 0.35} = 790$, so $790\,^\circ\mathrm{C}$.
2. Hardening temperature: $790 + 30 = 820$ and $790 + 50 = 840$, so $820$ to $840\,^\circ\mathrm{C}$.
3. Rates in water ($\Delta T = 300\,^\circ\mathrm{C}$): surface $\dfrac{300}{1.2} = 250\,^\circ\mathrm{C/s}$, core $\dfrac{300}{7.5} = 40\,^\circ\mathrm{C/s}$.
4. Rates in oil: surface $\dfrac{300}{4} = 75\,^\circ\mathrm{C/s}$, core $\dfrac{300}{15} = 20\,^\circ\mathrm{C/s}$.
5. Unalloyed steel ($v_\mathrm{k} = 180\,^\circ\mathrm{C/s}$): in water only the surface hardens ($250 > 180$), the core does not ($40 < 180$); in oil not even the surface hardens ($75 < 180$). The shaft is not hardened right through.
6. Alloy steel ($v_\mathrm{k} = 15\,^\circ\mathrm{C/s}$): in oil both the surface ($75 > 15$) and the core ($20 > 15$) cool faster than $v_\mathrm{k}$, so martensite forms over the whole cross-section. It would also harden in water, but water causes larger internal stresses, warping and cracks. We choose the alloy steel and oil.
7. Tempering for $34\,\mathrm{HRC}$: $T_\mathrm{p} = 500 + 100 \cdot \dfrac{38 - 34}{38 - 30} = 550$, so $550\,^\circ\mathrm{C}$.
8. For $32\,\mathrm{HRC}$: $T_\mathrm{p} = 500 + 100 \cdot \dfrac{38 - 32}{38 - 30} = 575$, so $575\,^\circ\mathrm{C}$.
9. The range $550$ to $575\,^\circ\mathrm{C}$ is below $A_1 = 727\,^\circ\mathrm{C}$ and belongs to high-temperature tempering ($500$–$650\,^\circ\mathrm{C}$), so it is permissible.
10. Answer: (a) we harden from $820$ to $840\,^\circ\mathrm{C}$; (b) the alloy steel, cooled in oil; (c) we temper straight after hardening at around $560\,^\circ\mathrm{C}$. Hardening followed by high-temperature tempering is quenching and tempering.

### Task 2

Describe precisely how pearlite and martensite form from austenite. Justify why martensite is hard, why the composition does not change when it forms, and why steel with $0.10\,\%$ C hardly hardens at all when quenched.

**Rešitev:**

1. Starting point: above $A_3$ the steel is austenite (FCC lattice), in which all the carbon is dissolved.
2. Pearlite: below $A_1$ austenite changes into ferrite, which dissolves at most $0.022\,\%$ C. The surplus carbon has to move by diffusion from the ferrite into cementite $\mathrm{Fe_3C}$. Alternating layers of ferrite and cementite form. Diffusion needs time, so pearlite forms only when cooling is slow enough; the slower it is, the thicker the layers and the softer the steel.
3. Martensite: when cooling is faster than $v_\mathrm{k}$, the carbon has no time to diffuse. The FCC lattice flips into a body-centred lattice in a sudden shear movement, the carbon stays trapped and stretches the lattice in one direction: the lattice is tetragonal.
4. Composition: since there is no diffusion, every carbon atom stays where it was in the austenite. Martensite therefore has the same carbon content as the austenite; only the crystal lattice changes.
5. Hardness: the trapped carbon atoms and the stresses in the supersaturated lattice hinder the movement of dislocations. Plastic deformation takes place through the movement of dislocations, so martensite is very hard, but at the same time brittle.
6. Steel with $0.10\,\%$ C: the hardness of martensite increases with carbon content. With so little trapped carbon the lattice is only slightly strained and the dislocations are hardly hindered. Noticeable hardening starts at about $0.3\,\%$ C; that is why the surface of such steel is enriched with carbon before hardening (carburising).

### Task 3

For each statement, justify whether it is true. (a) “After welding, a welded frame made of structural steel is annealed at $600\,^\circ\mathrm{C}$ to obtain fine grains.” (b) “A chisel made of steel with $0.8\,\%$ C is tempered at $600\,^\circ\mathrm{C}$ after hardening, so that it is as tough as possible.” (c) “Steel with $0.45\,\%$ C and $A_3 = 780\,^\circ\mathrm{C}$ can be hardened from $750\,^\circ\mathrm{C}$, because this is above $A_1$.”

**Rešitev:**

1. (a) False. At $600\,^\circ\mathrm{C}$ we are below $A_1 = 727\,^\circ\mathrm{C}$, so the steel does not change into austenite and the grains are not refined. This is stress relief annealing ($550$–$650\,^\circ\mathrm{C}$), which does make sense after welding, but for a different purpose.
2. Fine, uniform grains are obtained by normalising: heating to $A_3 + 30$–$50\,^\circ\mathrm{C}$ and cooling in air.
3. (b) False. $600\,^\circ\mathrm{C}$ is high-temperature tempering, intended for machine parts (shafts, gears, bolts). The hardness would drop too much and the cutting edge would quickly become blunt. Tools are tempered at low temperature, at $150$–$250\,^\circ\mathrm{C}$: the hardness decreases only a little, but the brittleness decreases enough.
4. (c) False. The steel is hypoeutectoid; between $A_1$ and $A_3$ it is still partly ferrite. This does not change into martensite during hardening, so soft spots remain in the piece.
5. The correct range is $780 + 30 = 810$ to $780 + 50 = 830$, so $810$ to $830\,^\circ\mathrm{C}$. Being above $A_1$ is enough only for hypereutectoid steels.

## Drugače: Na sliki

Imagine a graph: time on the horizontal axis (on a logarithmic scale, from $0.1\,\mathrm{s}$ to one day), temperature on the vertical axis. On it engineers draw an **isothermal transformation diagram** (TTT). For eutectoid steel it has the shape of a letter C, with a “nose” at about $550\,^\circ\mathrm{C}$ and about $1\,\mathrm{s}$. To the left of the C there is still austenite, to the right the transformation is complete.

Now draw heat treatment as the path of a pencil:

- *Annealing:* a gently sloping line that falls very slowly and crosses the C high up. Coarse pearlite forms there.
- *Hardening:* an almost vertical line that passes to the left of the nose without touching it and drops below the horizontal line $M_\mathrm{s}$ (about $220\,^\circ\mathrm{C}$ for this steel). Below it martensite forms.
- *Tempering:* from the bottom the line rises to a horizontal step below $A_1$, waits there and then falls.

The critical rate $v_\mathrm{k}$ is the gradient of the line that just touches the nose. Alloying elements shift the C to the right, so a less steep line (oil, air) also misses the nose.

## Drugače: Bolj natančno

Martensite has a body-centred tetragonal lattice. The ratio of the axes $c/a$ increases with carbon content, approximately $c/a \approx 1 + 0.045 \cdot w(\mathrm{C})$, where $w(\mathrm{C})$ is the mass fraction of carbon in per cent. The transformation is diffusionless: the fraction of martensite depends only on how far below $M_\mathrm{s}$ the piece is cooled. If it is not cooled below $M_\mathrm{f}$, the temperature at which the transformation finishes, some of the austenite remains untransformed (retained austenite).

In tempering, time and temperature are interchangeable. The Hollomon–Jaffe parameter

$$P = T\,(20 + \log t)$$

with the absolute temperature $T$ in kelvins and the time $t$ in hours gives the same hardness for the same $P$. One hour at $600\,^\circ\mathrm{C}$ ($873\,\mathrm{K}$):

$$P = 873 \cdot (20 + 0) = 17460$$

At $550\,^\circ\mathrm{C}$ ($823\,\mathrm{K}$) we get the same effect when $\log t = \frac{17460}{823} - 20 \approx 1.215$, that is after approximately $16$ hours. A temperature lower by $50\,^\circ\mathrm{C}$ requires a time sixteen times longer.

## Preveri se

? Which of the following is true of martensite?
- It forms by diffusion of carbon, so it needs a long holding time below $A_1$.
~ Diffusion is the route to pearlite. Martensite forms precisely because the carbon had no time for diffusion.
+ It is supersaturated with carbon, which stays trapped in the tetragonal lattice, so it is hard and brittle.
- It is just as soft as ferrite, only stacked differently.
~ The trapped carbon and the lattice stresses hinder dislocations, so martensite is much harder than ferrite.
> During rapid cooling the lattice flips without diffusion, the carbon stays trapped, the lattice is strained and the dislocations move with difficulty.

? The core of a piece of steel with a critical cooling rate of $v_\mathrm{k} = 140\,^\circ\mathrm{C/s}$ cools from $820$ to $520\,^\circ\mathrm{C}$ in $4\,\mathrm{s}$. Does the core harden?
- Yes, because $820\,^\circ\mathrm{C}$ is above $A_1$.
~ The hardening temperature is a condition, but it is not enough. The cooling rate decides.
- Yes, because the rate is $300\,^\circ\mathrm{C/s}$.
~ $300\,^\circ\mathrm{C}$ is the drop in temperature, not the rate. You have to divide it by the time.
+ No, because the rate is only $75\,^\circ\mathrm{C/s}$, which is less than $v_\mathrm{k}$.
> $v = \frac{300\,^\circ\mathrm{C}}{4\,\mathrm{s}} = 75\,^\circ\mathrm{C/s} < 140\,^\circ\mathrm{C/s}$; pearlite forms in the core.

? A student writes: “Steel with $0.45\,\%$ C has $A_1 = 727\,^\circ\mathrm{C}$ and $A_3 = 780\,^\circ\mathrm{C}$. I harden it from $750\,^\circ\mathrm{C}$, because this is above $A_1$, and cool it in water.” Where is the mistake?
- There is no mistake; above $A_1$ the steel is already austenite.
~ Between $A_1$ and $A_3$ hypoeutectoid steel is only partly austenite; the rest is ferrite.
- The mistake is the water: steel with $0.45\,\%$ C is hardened only in air.
~ Unalloyed steel has a large $v_\mathrm{k}$, so we quench it in water; air is too slow.
+ The temperature is too low: the ferrite does not transform, so soft spots remain. The right temperature is $810$–$830\,^\circ\mathrm{C}$.
> We heat hypoeutectoid steel to $A_3 + 30$–$50\,^\circ\mathrm{C}$ so that the whole piece is austenite.

? The same piece of the same steel is quenched once in water and once in oil. Which statement is true?
+ In water the cooling is faster; the piece is equally hard or harder, but the danger of warping and cracks is greater.
- In oil the piece is harder, because oil heats up more slowly.
~ Oil removes heat more slowly than water, so the cooling is slower and the hardness is lower or the same.
- There is no difference, because hardness depends only on carbon content.
~ Carbon determines how hard the martensite can be; whether martensite forms at all is decided by the cooling rate.
> Faster cooling reaches $v_\mathrm{k}$ more reliably, but it creates larger temperature differences and therefore internal stresses.

? While a hardened and tempered chisel is being ground, its tip turns blue, which means that it has heated up to about $300\,^\circ\mathrm{C}$. Before that it had been tempered at $200\,^\circ\mathrm{C}$. What happened?
- The tip hardened further and is now harder.
~ To harden, it would have to be heated above $A_3$ and cooled rapidly; $300\,^\circ\mathrm{C}$ is far below $A_1$.
+ The tip was tempered further and is now softer; the edge will become blunt sooner.
- Nothing, because $300\,^\circ\mathrm{C}$ is below $A_1$ and the structure does not change.
~ Below $A_1$ the phases do not change into austenite, but this is exactly where tempering takes place: a higher temperature means softer steel.
> Heating above the previous tempering temperature tempers the steel further. That is why we keep cooling the tool in water while grinding.

:::simboli
T_\mathrm{k} | hardening temperature | T_\mathrm{k} = A_3 + (30 \ldots 50)\,^\circ\mathrm{C} | ^\circ C
A_3 | upper transformation temperature (austenite boundary) | | ^\circ C | read from the phase diagram
A_1 | lower transformation temperature | | ^\circ C | $727\,^\circ\mathrm{C}$
v | average cooling rate | v = \frac{\Delta T}{\Delta t} | ^\circ C/s
\Delta T | drop in temperature | | ^\circ C
\Delta t | cooling time | | s
v_\mathrm{k} | critical cooling rate | | ^\circ C/s | faster cooling produces martensite
v_\mathrm{m} | cooling rate of the asteroid's core | | ^\circ C/s
v_\mathrm{z} | cooling rate in air | | ^\circ C/s
k | ratio of the cooling rates | k = \frac{v_\mathrm{z}}{v_\mathrm{m}} | –
T_\mathrm{p} | tempering temperature | T_\mathrm{p} = T_1 + (T_2 - T_1) \cdot \frac{H_1 - H}{H_1 - H_2} | ^\circ C
T_1, T_2 | tempering temperatures from the table | | ^\circ C
H | desired hardness | | HRC
H_1, H_2 | hardnesses at $T_1$ and $T_2$ | | HRC
P | Hollomon–Jaffe parameter | P = T\,(20 + \log t) | – | $T$ in K, $t$ in hours
T | absolute tempering temperature | | K
t | tempering time | | h
:::
