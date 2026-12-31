---
izvirnik: c4b36c390fea
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First scene: at the bottom of a diving pool, $4\,\mathrm{m}$ below the surface, your ears hurt. At $1\,\mathrm{m}$ you hardly feel them. The pool can be $50\,\mathrm{m}$ long or only $5\,\mathrm{m}$, the pain is the same.

Second scene: in water polo you push the ball under the water. Your hand has to press all the time, otherwise the ball jumps back to the surface.

They look like two different things: ears and a ball. In fact it is the same thing. Water presses on everything that is in it, and the deeper you go, the harder it presses. So it presses harder on the bottom of the ball than on the top, and the difference pushes the ball upwards. Almost all competition problems about pressure, floating and communicating vessels are solved with this one insight.

## Razlaga

**First one example from start to finish.** We lower a diving toy, a cube with a side of $10\,\mathrm{cm}$, into a pool. Its top face is $20\,\mathrm{cm}$ below the surface, the bottom one $30\,\mathrm{cm}$. The area of each face is $S = 0.1\,\mathrm{m} \cdot 0.1\,\mathrm{m} = 0.01\,\mathrm{m^2}$. We calculate with $g = 10\,\mathrm{N/kg}$, as is usual in competitions.

Above every square metre of a face stands a column of water. Its weight divided by the area is the **hydrostatic pressure**: the pressure that a liquid causes because of its weight. A column with area $S$, height $h$ and density $\rho$ has the mass $\rho S h$ and the weight $\rho g S h$. When we divide the weight by $S$, the pressure $\rho g h$ is left.

| face | depth | pressure | force on the face |
|---|---|---|---|
| top | $0.2\,\mathrm{m}$ | $2000\,\mathrm{Pa}$ | $20\,\mathrm{N}$ downwards |
| bottom | $0.3\,\mathrm{m}$ | $3000\,\mathrm{Pa}$ | $30\,\mathrm{N}$ upwards |
| side | from $0.2$ to $0.3\,\mathrm{m}$ | equal on opposite faces | cancel out |

The force on a face is pressure times area. The water presses equally on the side faces from the left and from the right, so these forces cancel out. What is left is the difference of the vertical ones: $30\,\mathrm{N} - 20\,\mathrm{N} = 10\,\mathrm{N}$ upwards. We call this force **upthrust**.

The volume of the cube is $0.001\,\mathrm{m^3}$. That is how much water the cube **displaces** (pushes out of its place). This water would have a mass of $1\,\mathrm{kg}$ and a weight of exactly $10\,\mathrm{N}$. That is no coincidence.

:::premisli
We lower the cube another $1\,\mathrm{m}$ deeper. Does the upthrust increase, decrease or stay the same? Predict, then check with the depths $1.2\,\mathrm{m}$ and $1.3\,\mathrm{m}$.
---
It stays the same. The force on the top face is now $120\,\mathrm{N}$, on the bottom one $130\,\mathrm{N}$. Both have grown by the same amount, and the difference is still $10\,\mathrm{N}$. The upthrust depends on the difference in depth between the faces, not on how deep the object is.
:::

**Generalisation 1: pressure.** The table shows that pressure increases in direct proportion to depth. For every liquid

$$p = \rho g h$$

The shape of the container does not matter: in a narrow tube and in a wide pool the pressure is the same at the same depth. That is why your ears hurt just as much in a small pool as in an Olympic one.

**Generalisation 2: upthrust.** For any object, the reasoning with the cube gives **Archimedes' principle**: the upthrust is equal to the weight of the liquid that the object displaces.

$$F_\mathrm{b} = \rho_\mathrm{t} g V_\mathrm{p}$$

Here $\rho_\mathrm{t}$ is the density of the liquid (not of the object), and $V_\mathrm{p}$ is the submerged volume of the object. The upthrust grows as long as you are submerging the object; once it is completely below the surface, it does not change any more.

In the simulation below (Upthrust), move the slider “lower the body” from $0$ to $100\,\%$. Notice that the upthrust grows only as long as the object is sinking into the liquid. Then change the liquid and see how the upthrust changes for the same volume.

**Generalisation 3: floating.** Two forces act on an object: the weight $F_g = mg$ downwards and the upthrust upwards. A completely submerged object sinks if its weight is greater than the upthrust. Because the same volume appears in both forces, this means: if the density of the object is greater than the density of the liquid. A less dense object rises to the surface and sticks out of it just enough for the upthrust to equal the weight ($\rho$ here is the density of the object):

$$\rho_\mathrm{t} g V_\mathrm{p} = \rho g V$$

From this follows a rule that saves a lot of calculation in competitions: the submerged fraction of the volume is the ratio of the densities.

$$\frac{V_\mathrm{p}}{V} = \frac{\rho}{\rho_\mathrm{t}}$$

Ice with a density of $920\,\mathrm{kg/m^3}$ in the sea with a density of $1030\,\mathrm{kg/m^3}$: $\dfrac{920}{1030} \approx 0.89$. An iceberg has almost nine tenths below the surface.

:::premisli
You drop an ice cube ($920\,\mathrm{kg/m^3}$) into a glass of alcohol with a density of $790\,\mathrm{kg/m^3}$. What does it do? Then you slowly add water and stir. When does something change?
---
At first it sinks. Even when the ice is completely submerged, it displaces alcohol with a smaller weight than the weight of the ice, because the density of alcohol is less than the density of ice. As you add water, the density of the mixture increases; when it exceeds $920\,\mathrm{kg/m^3}$, the upthrust is greater than the weight and the ice rises to the surface.
:::

**Generalisation 4: communicating vessels.** Communicating vessels are vessels that are connected at the bottom, for example a U-shaped tube. In a liquid at rest the pressure is the same everywhere at the same height, provided that the points are connected by the same liquid without a break. If there is one liquid in all the arms, the surfaces are at the same height, whatever the shape of the arms.

If we pour another liquid, which does not mix with water, into one arm, we choose the plane where the boundary between the liquids is. Below it there is water in both arms, so the pressure on this plane is the same in both arms. In $\rho_1 g h_1 = \rho_2 g h_2$ the $g$ cancels:

$$\rho_1 h_1 = \rho_2 h_2$$

We measure the heights $h_1$ and $h_2$ from the boundary upwards. The less dense liquid stands higher.

:::risba skica
opis: A U-tube. In the left arm there is water up to a height of 18 cm. In the right arm there is water at the bottom up to the boundary at a height of 10 cm, and above it oil up to a height of 20 cm. The dashed horizontal line at the height of the boundary shows that the water above the boundary is 8 cm high in the left arm and the oil in the right one 10 cm.
območje: -6; 0 .. 28; 26
enota: 9
pravokotnik: 3; 2 .. 19; 5 | modra
pravokotnik: 3; 5 .. 7; 18 | modra
pravokotnik: 15; 5 .. 19; 10 | modra
pravokotnik: 15; 10 .. 19; 20 | oranžna
črta: 3; 24 -> 3; 2 -> 19; 2 -> 19; 24 | debelo
črta: 7; 24 -> 7; 5 -> 15; 5 -> 15; 24 | debelo
črta: -1; 10 -> 23; 10 | siva črtkano
napis: 11; 11 | boundary | nad | siva
puščica: 1; 10 -> 1; 18 | 8 cm | levo
puščica: 21; 10 -> 21; 20 | 10 cm | desno
napis: 5; 21 | water | nad
napis: 17; 22 | oil | nad
:::

## Rešeni primeri

### Example 1: ears at the bottom of a pool

A diving pool is $4\,\mathrm{m}$ deep. What is the hydrostatic pressure at the bottom? With what force does the water there press on an eardrum with an area of $0.5\,\mathrm{cm^2}$?

**Podatki:** $h = 4\,\mathrm{m}$, $\rho = 1000\,\mathrm{kg/m^3}$, $g = 10\,\mathrm{N/kg}$, $S = 0.5\,\mathrm{cm^2}$
**Iščemo:** the pressure $p$ and the force $F$

:::formula
$p = \rho g h$, then $F = p \cdot S$
:::

**Rešitev:**

1. Pressure at the bottom: $p = 1000 \cdot 10 \cdot 4 = 40\,000\,\mathrm{Pa}$, which is $40\,\mathrm{kPa}$.
2. We convert the area to square metres, because a pascal is a newton per square metre: $0.5\,\mathrm{cm^2} = 0.00005\,\mathrm{m^2}$.
3. Force: $F = 40\,000 \cdot 0.00005 = 2\,\mathrm{N}$.
4. Answer: the pressure at the bottom is $40\,\mathrm{kPa}$; the water presses on the eardrum with a force of $2\,\mathrm{N}$, as if you had placed $200\,\mathrm{g}$ on it.

### Example 2: a swimming kickboard

A foam kickboard has a volume of $3\,\mathrm{dm^3}$ and a mass of $0.3\,\mathrm{kg}$. What fraction of the board is under water when it floats freely? With what force must you push it for it to be completely under water?

**Podatki:** $V = 3\,\mathrm{dm^3} = 0.003\,\mathrm{m^3}$, $m = 0.3\,\mathrm{kg}$, $\rho_\mathrm{t} = 1000\,\mathrm{kg/m^3}$, $g = 10\,\mathrm{N/kg}$
**Iščemo:** the fraction $\dfrac{V_\mathrm{p}}{V}$ and the force of the hand $F$

:::formula
$\dfrac{V_\mathrm{p}}{V} = \dfrac{\rho}{\rho_\mathrm{t}}$; when the whole board is under water: $F = \rho_\mathrm{t} g V - mg$
:::

**Rešitev:**

1. Density of the board: $\rho = \dfrac{0.3}{0.003} = 100\,\mathrm{kg/m^3}$.
2. Fraction under water: $\dfrac{100}{1000} = 0.1$, so one tenth of the board ($0.3\,\mathrm{dm^3}$).
3. When the whole board is under water, the upthrust is $F_\mathrm{b} = 1000 \cdot 10 \cdot 0.003 = 30\,\mathrm{N}$.
4. The weight of the board is $F_g = 0.3 \cdot 10 = 3\,\mathrm{N}$. The hand must add the difference, because the weight and the force of the hand together must balance the upthrust: $F = 30 - 3 = 27\,\mathrm{N}$.
5. Answer: when it floats freely, the board has one tenth of its volume under water; you submerge it completely with a force of $27\,\mathrm{N}$.

### Example 3: oil in a U-tube

There is water in a U-tube with arms of equal width. We pour oil with a density of $800\,\mathrm{kg/m^3}$ into the right arm so that the oil column is $10\,\mathrm{cm}$ high. By how much does the water surface in the left arm rise? By how much is the oil surface higher than the water surface? (The drawing in the explanation shows the situation after the oil has been poured in.)

**Podatki:** $h_1 = 10\,\mathrm{cm}$ (oil), $\rho_1 = 800\,\mathrm{kg/m^3}$, $\rho_2 = 1000\,\mathrm{kg/m^3}$ (water), arms of equal width
**Iščemo:** the rise of the water $x$ in the left arm and the difference between the surfaces $\Delta h$

:::formula
At the height of the boundary: $\rho_1 h_1 = \rho_2 h_2$
:::

**Rešitev:**

1. Below the oil–water boundary there is water in both arms, so the pressure at the height of the boundary is the same in both arms.
2. Height of the water above the boundary in the left arm: $h_2 = \dfrac{800 \cdot 10}{1000} = 8\,\mathrm{cm}$.
3. The boundary in the right arm goes down by $x$, and the surface in the left one rises by the same $x$, because the cross-section is the same and the water only moves across. So the water surface on the left is $2x$ above the boundary, and this is exactly $h_2$: $2x = 8\,\mathrm{cm}$, which gives $x = 4\,\mathrm{cm}$.
4. Difference between the surfaces: $\Delta h = h_1 - h_2 = 10 - 8 = 2\,\mathrm{cm}$.
5. Answer: the water in the left arm rises by $4\,\mathrm{cm}$; the oil surface is $2\,\mathrm{cm}$ higher than the water surface.

### Example 4: now you (a kayak on a river and at sea)

A kayaker with a mass of $70\,\mathrm{kg}$ is sitting in a kayak with a mass of $20\,\mathrm{kg}$. How many litres of the kayak are below the surface on a river ($1000\,\mathrm{kg/m^3}$), and how many at sea ($1030\,\mathrm{kg/m^3}$)?

**Podatki:** $m = 70\,\mathrm{kg} + 20\,\mathrm{kg} = 90\,\mathrm{kg}$, $\rho_\mathrm{r} = 1000\,\mathrm{kg/m^3}$, $\rho_\mathrm{m} = 1030\,\mathrm{kg/m^3}$, $g = 10\,\mathrm{N/kg}$
**Iščemo:** the submerged volume $V_\mathrm{p}$ on the river and at sea

:::formula
Floating: $\rho_\mathrm{t} g V_\mathrm{p} = mg$, so $V_\mathrm{p} = \dfrac{m}{\rho_\mathrm{t}}$
:::

**Rešitev:**

1. The kayak floats, so the upthrust is equal to the total weight; $g$ cancels on both sides.
2. On the river: $V_\mathrm{p} = \dfrac{90}{1000} = 0.09\,\mathrm{m^3} = 90\,\mathrm{L}$.
3. Calculate the volume at sea yourself and say whether the kayak sits deeper or less deep.

:::premisli
What is $V_\mathrm{p}$ at sea?
---
$V_\mathrm{p} = \dfrac{90}{1030} \approx 0.087\,\mathrm{m^3}$, about $87\,\mathrm{L}$. At sea about $3\,\mathrm{L}$ less of the kayak is submerged, because denser water gives the same upthrust with a smaller displaced volume.
:::

## Pogoste napake

- **“More water, more pressure.”** If you think that the pressure at the bottom of a large lake is greater than at the same depth in a narrow tube, you are counting the amount of water. The pressure depends only on the depth and the density: $p = \rho g h$. Correction: find the depth in the problem and ignore the width of the container.
- **“Deeper, more upthrust.”** Pressure does increase with depth, but equally on the top and the bottom face. Once the object is completely under water, the upthrust is the same at every depth. Correction: the upthrust changes only with the submerged volume.
- **“A heavier object gets more upthrust.”** Upthrust does not know the mass of the object; it depends on the density of the liquid and the displaced volume. A lead cube and a wooden cube of the same size, both completely under water, get the same upthrust. The weight only decides whether the object sinks.
- **The whole volume for a floating object.** If you put the whole $V$ into $\rho_\mathrm{t} g V$ for a floating board, you get an upthrust greater than the weight, and an object that should not be at rest. Correction: when an object floats, use $V_\mathrm{p}$ and set the upthrust equal to the weight.
- **Equal surfaces with two liquids.** The surfaces are at the same height only if there is the same liquid in the arms. With oil and water you set $\rho_1 h_1 = \rho_2 h_2$ at the height of the boundary; the less dense liquid stands higher.

## Povzetek

- Hydrostatic pressure: $p = \rho g h$; it depends only on the density of the liquid and the depth, not on the shape of the container.
- Upthrust (Archimedes' principle): $F_\mathrm{b} = \rho_\mathrm{t} g V_\mathrm{p}$, the weight of the displaced liquid; for a completely submerged object it does not depend on the depth.
- An object floats if its density is less than the density of the liquid; the fraction below the surface is $\dfrac{\rho}{\rho_\mathrm{t}}$.
- The force with which you completely submerge a floating object is the upthrust minus the weight.
- Communicating vessels: one liquid, equal surfaces; two liquids, $\rho_1 h_1 = \rho_2 h_2$ from the boundary upwards.
- Strategy: choose a horizontal plane below which there is the same liquid, and set the pressures equal.

## Drugače: Z analogijo

Imagine a human pyramid of fans. Whoever stands at the top supports nobody. Each lower row supports everyone above it. The bottom row carries the greatest load. A wider pyramid has more people, but also more supporters, so everyone at the bottom supports the same. It is the same with water: each layer supports the weight of the column above it, so the pressure increases with depth.

Upthrust is like a tug-of-war between two teams. The bottom team (the water below the object) is always slightly stronger than the top one, because it stands deeper. If both teams get the same reinforcements (you lower the object deeper), the bottom one wins with the same advantage as before. The advantage is exactly the weight of the displaced water.

## Drugače: Bolj natančno

Above the surface there is also air with the air pressure $p_0$, about $100\,\mathrm{kPa}$. So the total pressure at the depth $h$ is $p_0 + \rho g h$. At a depth of $10\,\mathrm{m}$ in water the hydrostatic pressure is $1000 \cdot 10 \cdot 10 = 100\,000\,\mathrm{Pa}$, so the total pressure there is twice as large as at the surface. In problems with communicating vessels $p_0$ cancels, because it acts equally on both open surfaces.

Upthrust acts in air too, except that the density of air (about $1.2\,\mathrm{kg/m^3}$) is small. That is why we usually neglect it when weighing solid objects, whereas it is exactly what lifts a balloon.

The rule $\rho_1 h_1 = \rho_2 h_2$ holds only when the liquids are at rest and do not mix. Gases are compressible, so their density is not constant with height, and the formula $p = \rho g h$ holds only for small differences in height.

## Preveri se

? A water polo player is holding the ball completely under water. Which sentence describes the upthrust on the ball correctly?
- The upthrust is equal to the weight of the ball.
~ That is true only when the ball floats freely. Under water the upthrust is greater than the weight, so you have to hold the ball down.
+ The upthrust is equal to the weight of the water that the ball displaces.
- The deeper the ball is, the greater the upthrust.
~ Once the ball is completely under water, the forces on the top and the bottom grow equally with depth, and the difference stays the same.
> Archimedes' principle: $F_\mathrm{b} = \rho_\mathrm{t} g V_\mathrm{p}$, the weight of the displaced water.

? Put the places in order from the lowest to the highest hydrostatic pressure ($g = 10\,\mathrm{N/kg}$).
1. $1\,\mathrm{m}$ deep in water ($1000\,\mathrm{kg/m^3}$)
2. $2.5\,\mathrm{m}$ deep in oil ($800\,\mathrm{kg/m^3}$)
3. $2\,\mathrm{m}$ deep in the sea ($1030\,\mathrm{kg/m^3}$)
4. $0.2\,\mathrm{m}$ deep in mercury ($13\,600\,\mathrm{kg/m^3}$)
> The pressures are $10\,000$, $20\,000$, $20\,600$ and $27\,200\,\mathrm{Pa}$. What counts is the product $\rho h$, not just the depth.

? An ice cube is floating in a glass that is filled with water to the brim. What happens when the ice melts?
- Water runs over the edge.
~ Part of the ice does stick out of the water, but the melted ice takes up less space than the ice.
- The surface goes down.
~ Floating ice displaces exactly as much water as it weighs itself, no less.
+ The surface stays the same.
> Floating ice displaces water with the same mass as its own. When it melts, exactly as much water is formed as it displaced before, so it fills exactly this volume.

? In a U-tube there are water and an unknown liquid that does not mix with water. Read the heights above the boundary from the drawing and calculate the density of the unknown liquid ($\rho_\mathrm{water} = 1000\,\mathrm{kg/m^3}$).
:::risba skica
opis: A U-tube. Left arm: the water reaches 9 cm above the dashed boundary. Right arm: above the boundary there is an unknown liquid, 12 cm high. Below the boundary there is water in both arms.
območje: -6; 0 .. 28; 26
enota: 9
pravokotnik: 3; 2 .. 19; 5 | modra
pravokotnik: 3; 5 .. 7; 17 | modra
pravokotnik: 15; 5 .. 19; 8 | modra
pravokotnik: 15; 8 .. 19; 20 | oranžna
črta: 3; 24 -> 3; 2 -> 19; 2 -> 19; 24 | debelo
črta: 7; 24 -> 7; 5 -> 15; 5 -> 15; 24 | debelo
črta: -1; 8 -> 23; 8 | siva črtkano
napis: 11; 9 | boundary | nad | siva
puščica: 1; 8 -> 1; 17 | 9 cm | levo
puščica: 21; 8 -> 21; 20 | 12 cm | desno
napis: 5; 20 | water | nad
napis: 17; 22 | liquid | nad
:::
= 750 kg/m³ | 5
~ 1333 | You turned the ratio upside down. The less dense liquid stands higher, so its density must be less than the density of water.
> At the height of the boundary: $\rho \cdot 12 = 1000 \cdot 9$, so $\rho = 750\,\mathrm{kg/m^3}$.

? A wooden float with a density of $600\,\mathrm{kg/m^3}$ and a volume of $2\,\mathrm{dm^3}$ is floating on water. What is the greatest number of kilograms you can load onto it so that it only just does not sink below the surface?
= 0.8 kg | 0.01
~ 2 | That is the mass of the water displaced by the whole float. The float uses part of the upthrust for its own weight.
~ 1.2 | That is the mass of the float, not of the load.
> When the whole float is only just under water, the upthrust is equal to the weight of $2\,\mathrm{kg}$ of water. The float has a mass of $1.2\,\mathrm{kg}$, so $2 - 1.2 = 0.8\,\mathrm{kg}$ is left for the load.

:::simboli
p | hydrostatic pressure | p = \rho g h | Pa
\rho | density (of the liquid for pressure, of the object for floating) | \rho = \frac{m}{V} | kg/m^3
g | acceleration due to gravity | | N/kg | in competitions $10\,\mathrm{N/kg}$
h | depth below the surface | | m
F | force of the liquid on a face | F = p \cdot S | N | in Example 2, the force of the hand that holds the board under water
S | area of the face | | m^2
F_\mathrm{b} | upthrust | F_\mathrm{b} = \rho_\mathrm{t} g V_\mathrm{p} | N
\rho_\mathrm{t} | density of the liquid | | kg/m^3
V_\mathrm{p} | submerged (displaced) volume | | m^3
V | volume of the object | | m^3
m | mass of the object | | kg
F_g | weight | F_g = m g | N
\rho_1, \rho_2 | densities of the liquids in communicating vessels | | kg/m^3
h_1, h_2 | heights of the liquids above the boundary | | m
x | rise of the water in the left arm | | cm
\Delta h | difference between the surfaces | \Delta h = h_1 - h_2 | cm
\rho_\mathrm{r} | density of river water | | kg/m^3
\rho_\mathrm{m} | density of sea water | | kg/m^3
:::

<<RACUN
vrednost: 1000*10*0.2 | 2000
vrednost: 1000*10*0.3 | 3000
vrednost: 3000*0.01-2000*0.01 | 10
vrednost: 1000*10*0.001 | 10
vrednost: 1000*10*1.3*0.01-1000*10*1.2*0.01 | 10
vrednost: 920/1030 | 0.89
vrednost: 1000*10*4 | 40000
enote: 0.5*cm^2 | 0.00005*m^2
vrednost: 40000*0.00005 | 2
vrednost: 0.3/0.003 | 100
vrednost: 1000*10*0.003 | 30
vrednost: 1000*10*0.003-0.3*10 | 27
resi: 800*10=1000*h | h | 8
resi: 2*x=8 | x | 4
vrednost: 90/1000 | 0.09
vrednost: 90/1030 | 0.087
vrednost: 1030*10*2 | 20600
vrednost: 13600*10*0.2 | 27200
resi: r*12=1000*9 | r | 750
vrednost: (1000-600)*0.002 | 0.8
vrednost: 100/1000 | 0.1
vrednost: 0.3*10 | 3
vrednost: 10-8 | 2
vrednost: 800*10*2.5 | 20000
vrednost: 1000*10*10 | 100000
>>
