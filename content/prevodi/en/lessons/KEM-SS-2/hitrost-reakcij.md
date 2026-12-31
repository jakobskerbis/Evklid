---
izvirnik: abb7951d80b8
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Molecules in air fly faster than sound. Sound travels at about $340\,\mathrm{m/s}$, a nitrogen molecule at room temperature at about $470\,\mathrm{m/s}$ on average, and a hydrogen molecule even at about $1760\,\mathrm{m/s}$. At ordinary air pressure, each molecule collides with others several billion times a second.

Now for the paradox. A mixture of hydrogen and oxygen can stand in a closed container for years without anything happening. The reaction would release a lot of energy, the particles are colliding all the time, and yet nothing. When you bring a spark near the mixture, you hear a loud **pop**.

How is it possible that billions of collisions a second do nothing, while a single spark does everything?

## Razlaga

**A collision is not enough.** Imagine two particles flying towards each other. Depending on energy and orientation, there are four possibilities:

| energy | orientation | outcome |
|---|---|---|
| too small | wrong | bounce |
| too small | right | bounce |
| enough | wrong | bounce |
| enough | right | product |

The sketch shows what orientation means: particle C reacts with particle AB only if it hits end A.

:::risba skica
opis: Two collisions of particle C with particle AB. Left: C flies towards end A, the orientation is right, and the caption below the picture says “product forms”. Right: C flies towards end B, the orientation is wrong, and the caption below the picture says “bounce”.
območje: 0; -1 .. 20; 6,4
krog: 3; 4 | 1,2 | siva
napis: 3; 4 | B | sredina
krog: 4,9; 4 | 0,7 | modra
napis: 4,9; 4 | A | sredina
krog: 8,4; 4 | 0,7 | oranžna
napis: 8,4; 4 | C | sredina
puščica: 7,6; 4 -> 5,8; 4
napis: 5; 1,6 | C hits A: | sredina
napis: 5; 0,6 | right orientation | sredina
napis: 5; -0,4 | product forms | sredina
črta: 10; -0,8 -> 10; 6,2 | siva črtkano
krog: 17; 4 | 1,2 | siva
napis: 17; 4 | B | sredina
krog: 18,9; 4 | 0,7 | modra
napis: 18,9; 4 | A | sredina
krog: 12,4; 4 | 0,7 | oranžna
napis: 12,4; 4 | C | sredina
puščica: 13,2; 4 -> 15,6; 4
napis: 15; 1,6 | C hits B: | sredina
napis: 15; 0,6 | wrong orientation | sredina
napis: 15; -0,4 | bounce | sredina
:::

Only the last collision in the table is a **successful collision**. The minimum energy that two particles must have when they collide for the reaction to take place is called the **activation energy** $E_\mathrm{a}$. At room temperature, only a negligible fraction of hydrogen and oxygen molecules have this much energy: there are too few successful collisions for us to notice anything. A spark heats the mixture locally, a few molecules react, the energy released heats their neighbours, and the reaction spreads.

**The energy hill.** Draw the path from reactants to products as a road over a hill. The reactants are at the lower left, and the products even lower on the right. In between is the top, the **transition state** (activated complex), which is $E_\mathrm{a}$ higher than the reactants. A particle without enough energy does not climb to the top.

The picture, an energy diagram, shows such a hill for the decomposition of hydrogen peroxide, $\mathrm{2\,H_2O_2 \rightarrow 2\,H_2O + O_2}$. The energy is given per mole of peroxide. The top is about $75\,\mathrm{kJ/mol}$ above the reactants: this is $E_\mathrm{a}$ (the black arrow on the far left); the orange arrow next to it shows $E_\mathrm{a}$ with platinum. The products are $98\,\mathrm{kJ/mol}$ below the reactants, and this is how much energy is released (the enthalpy of reaction $\Delta H = -98\,\mathrm{kJ/mol}$). The dashed curve belongs to the same reaction with a catalyst.

:::risba graf
opis: The energy hill for the decomposition of hydrogen peroxide. The energy is in kJ per mole of hydrogen peroxide. The reactants are at height 0, the products at −98. The solid curve without a catalyst rises to a top at 75 kJ/mol, the dashed curve with platinum as the catalyst only to 49 kJ/mol. Both start and end at the same height. The arrows on the left show both activation energies from the level of the reactants to the top, and the arrow on the right shows the 98 released.
x: 0 .. 10 | 10 | progress of reaction
y: -120 .. 100 | 20 | energy (kJ/mol)
višina: 240
oznake: ne
oznakay: 0 | 0
oznakay: 49 | 49
oznakay: 75 | 75
oznakay: -98 | −98
f: 0 | modra | 0 .. 2
f: 75*(1-cos(pi*(x-2)/3))/2 | modra | 2 .. 5
f: 75-173*(1-cos(pi*(x-5)/3))/2 | modra | 5 .. 8
f: -98 | modra | 8 .. 10
f: 49*(1-cos(pi*(x-2)/3))/2 | oranžna črtkano | 2 .. 5
f: 49-147*(1-cos(pi*(x-5)/3))/2 | oranžna črtkano | 5 .. 8
puščica: 0,6; 0 -> 0,6; 75
črta: 0,4; 75 -> 5; 75 | siva črtkano
puščica: 1,4; 0 -> 1,4; 49 | | | oranžna
črta: 1,2; 49 -> 5; 49 | siva črtkano
črta: 2; 0 -> 9,6; 0 | siva črtkano
puščica: 9,2; 0 -> 9,2; -98 | 98 | levo
napis: 2,2; -14 | reactants | desno
napis: 9,8; -110 | products | levo
napis: 5; 88 | without catalyst: E_a = 75 | sredina
napis: 9,9; 55 | Pt: E_a = 49 | levo | oranžna
:::

The **rate of reaction** tells you how much reactant is used up or how much product forms in one second. When magnesium reacts with an acid, louder fizzing of hydrogen bubbles means a faster reaction.

**What affects the rate.** Each factor changes either the number of collisions or the fraction that are successful:

| factor | what happens to the particles |
|---|---|
| higher concentration | more particles, more collisions |
| higher temperature | more successful collisions |
| more finely divided solid | larger surface for collisions |
| catalyst | lower hill |

All four factors speed the reaction up: concentration and surface increase the number of collisions, temperature and a catalyst the fraction that are successful. For gases, a higher pressure means more particles in the same space, so a higher concentration. The fifth factor is the nature of the substance: different substances have different bonds and therefore hills of different heights.

A cube with an edge of $2\,\mathrm{cm}$ shows why particle size matters so much. Its surface area is $6 \cdot 4 = 24$, that is $24\,\mathrm{cm^2}$. We cut it into $8$ cubes with an edge of $1\,\mathrm{cm}$: the amount of substance is the same, but the surface area is $8 \cdot 6 = 48$, that is $48\,\mathrm{cm^2}$.

:::risba skica
opis: On the left, one cube with an edge of 2 cm and a surface area of 24 cm². On the right, the same cube cut into 8 cubes with an edge of 1 cm, moved apart; the total surface area is 48 cm².
območje: 0; 0 .. 19,4; 7,6
pravokotnik: 1; 2 .. 5; 6 | modra
črta: 1; 6 -> 2; 7 -> 6; 7 -> 5; 6 | modra
črta: 6; 7 -> 6; 3 -> 5; 2 | modra
napis: 3,7; 0,8 | edge 2 cm: 24 cm^2 | sredina
puščica: 6,5; 4,2 -> 8,3; 4,2
pravokotnik: 8,8; 1,8 .. 10,8; 3,8 | oranžna
črta: 8,8; 3,8 -> 9,3; 4,3 -> 11,3; 4,3 -> 10,8; 3,8 | oranžna
črta: 11,3; 4,3 -> 11,3; 2,3 -> 10,8; 1,8 | oranžna
pravokotnik: 11,4; 1,8 .. 13,4; 3,8 | oranžna
črta: 11,4; 3,8 -> 11,9; 4,3 -> 13,9; 4,3 -> 13,4; 3,8 | oranžna
črta: 13,9; 4,3 -> 13,9; 2,3 -> 13,4; 1,8 | oranžna
pravokotnik: 14; 1,8 .. 16; 3,8 | oranžna
črta: 14; 3,8 -> 14,5; 4,3 -> 16,5; 4,3 -> 16; 3,8 | oranžna
črta: 16,5; 4,3 -> 16,5; 2,3 -> 16; 1,8 | oranžna
pravokotnik: 16,6; 1,8 .. 18,6; 3,8 | oranžna
črta: 16,6; 3,8 -> 17,1; 4,3 -> 19,1; 4,3 -> 18,6; 3,8 | oranžna
črta: 19,1; 4,3 -> 19,1; 2,3 -> 18,6; 1,8 | oranžna
pravokotnik: 8,8; 4,6 .. 10,8; 6,6 | oranžna
črta: 8,8; 6,6 -> 9,3; 7,1 -> 11,3; 7,1 -> 10,8; 6,6 | oranžna
črta: 11,3; 7,1 -> 11,3; 5,1 -> 10,8; 4,6 | oranžna
pravokotnik: 11,4; 4,6 .. 13,4; 6,6 | oranžna
črta: 11,4; 6,6 -> 11,9; 7,1 -> 13,9; 7,1 -> 13,4; 6,6 | oranžna
črta: 13,9; 7,1 -> 13,9; 5,1 -> 13,4; 4,6 | oranžna
pravokotnik: 14; 4,6 .. 16; 6,6 | oranžna
črta: 14; 6,6 -> 14,5; 7,1 -> 16,5; 7,1 -> 16; 6,6 | oranžna
črta: 16,5; 7,1 -> 16,5; 5,1 -> 16; 4,6 | oranžna
pravokotnik: 16,6; 4,6 .. 18,6; 6,6 | oranžna
črta: 16,6; 6,6 -> 17,1; 7,1 -> 19,1; 7,1 -> 18,6; 6,6 | oranžna
črta: 19,1; 7,1 -> 19,1; 5,1 -> 18,6; 4,6 | oranžna
napis: 13,7; 0,8 | 8 cubes, edge 1 cm: 48 cm^2 | sredina
:::

:::premisli
You dip a magnesium ribbon first into hydrochloric acid with a concentration of $1\,\mathrm{mol/L}$, and then another into acid with $2\,\mathrm{mol/L}$. Predict how the fizzing will differ. What changes in the more concentrated acid: the speed of the acid particles, their energy or their number?
---
The more concentrated acid fizzes more strongly. There are twice as many acid particles in the same space, so they hit the magnesium surface more often each second and more hydrogen forms per second.
:::

**Temperature has a stronger effect than you would expect.** On heating from $20\,^\circ\mathrm{C}$ to $30\,^\circ\mathrm{C}$, the particles move only about $2\,\%$ faster. And yet the rate of many reactions roughly doubles. This is called the **$10\,^\circ\mathrm{C}$ rule** (van 't Hoff's rule). It holds only approximately.

In the simulation “Rate of reaction and particle collisions” below, set $25$ particles and compare $0\,^\circ\mathrm{C}$ with $100\,^\circ\mathrm{C}$. At the higher temperature, expect a larger percentage of successful collisions in the readout and a steeper fall in the graph of the number of A particles. There are few particles, so the percentage varies from run to run: repeat the experiment two or three times at each temperature with the Again button, and also compare the time in which half of the A particles react.

:::premisli
Why does the rate double, even though the particles are only about $2\,\%$ faster and there are also only slightly more collisions?
---
Because what counts is not the number of collisions but the number of *successful* collisions. The fraction of particles with an energy of at least $E_\mathrm{a}$ is small and grows quickly as the temperature rises: just a little more energy takes many more particles over the top of the hill.
:::

The picture shows how energy is distributed among the particles: most particles have little energy (the peak of the curve is at about $1.2\,\mathrm{kJ/mol}$), and fewer and fewer have a lot. The whole area under the curve represents all the particles; the shaded tail to the right of the dashed line $E_\mathrm{a}$ is the fraction of particles that can react. A low hill has been chosen for the drawing, $E_\mathrm{a} = 10\,\mathrm{kJ/mol}$, so that the tail can be seen at all: at $20\,^\circ\mathrm{C}$ it contains $4.19\,\%$ of the particles. The grey dashed curve shows the same particles at $100\,^\circ\mathrm{C}$: it is lower and stretched to the right, and its tail is thicker.

:::risba graf
opis: Distribution of particle energy. From zero the curve rises quickly to a peak at low energy and then falls gently towards the right. The vertical dashed line marks the activation energy {a} kJ/mol; the shaded tail to the right of it is the particles with enough energy. In the app, two sliders change the temperature and the activation energy. At {T} °C and an activation energy of {a} kJ/mol, the tail contains {100*(((1/(1+0.3275911*sqrt(a/(0.008314*(T+273.15)))))*(0.254829592+(1/(1+0.3275911*sqrt(a/(0.008314*(T+273.15)))))*(-0.284496736+(1/(1+0.3275911*sqrt(a/(0.008314*(T+273.15)))))*(1.421413741+(1/(1+0.3275911*sqrt(a/(0.008314*(T+273.15)))))*(-1.453152027+(1/(1+0.3275911*sqrt(a/(0.008314*(T+273.15)))))*1.061405429)))))*exp(-a/(0.008314*(T+273.15)))+1.1283792*sqrt(a/(0.008314*(T+273.15)))*exp(-a/(0.008314*(T+273.15)))):.2} % of the particles. For comparison, the grey dashed curve shows the distribution at 100 °C: it is lower and stretched to the right, and its tail is thicker.
x: 0 .. 40 | 5 | energy (kJ/mol)
y: 0 .. 22 | 22 | number of particles
višina: 220
oznake: ne
oznakax: 0 | 0
oznakax: 10 | 10
oznakax: 20 | 20
oznakax: 30 | 30
drsnik: T | 20 .. 100 | 10 | 20 | temperature in °C
drsnik: a | 6 .. 20 | 2 | 10 | activation energy in kJ/mol
lik: a; 0 -> a+0; 100*1.1283792*sqrt(a+0)*exp(-(a+0)/(0.008314*(T+273.15)))/((0.008314*(T+273.15))*sqrt((0.008314*(T+273.15)))) -> a+1; 100*1.1283792*sqrt(a+1)*exp(-(a+1)/(0.008314*(T+273.15)))/((0.008314*(T+273.15))*sqrt((0.008314*(T+273.15)))) -> a+2; 100*1.1283792*sqrt(a+2)*exp(-(a+2)/(0.008314*(T+273.15)))/((0.008314*(T+273.15))*sqrt((0.008314*(T+273.15)))) -> a+3; 100*1.1283792*sqrt(a+3)*exp(-(a+3)/(0.008314*(T+273.15)))/((0.008314*(T+273.15))*sqrt((0.008314*(T+273.15)))) -> a+4; 100*1.1283792*sqrt(a+4)*exp(-(a+4)/(0.008314*(T+273.15)))/((0.008314*(T+273.15))*sqrt((0.008314*(T+273.15)))) -> a+5; 100*1.1283792*sqrt(a+5)*exp(-(a+5)/(0.008314*(T+273.15)))/((0.008314*(T+273.15))*sqrt((0.008314*(T+273.15)))) -> a+6; 100*1.1283792*sqrt(a+6)*exp(-(a+6)/(0.008314*(T+273.15)))/((0.008314*(T+273.15))*sqrt((0.008314*(T+273.15)))) -> a+8; 100*1.1283792*sqrt(a+8)*exp(-(a+8)/(0.008314*(T+273.15)))/((0.008314*(T+273.15))*sqrt((0.008314*(T+273.15)))) -> a+10; 100*1.1283792*sqrt(a+10)*exp(-(a+10)/(0.008314*(T+273.15)))/((0.008314*(T+273.15))*sqrt((0.008314*(T+273.15)))) -> a+13; 100*1.1283792*sqrt(a+13)*exp(-(a+13)/(0.008314*(T+273.15)))/((0.008314*(T+273.15))*sqrt((0.008314*(T+273.15)))) -> a+16; 100*1.1283792*sqrt(a+16)*exp(-(a+16)/(0.008314*(T+273.15)))/((0.008314*(T+273.15))*sqrt((0.008314*(T+273.15)))) -> a+16; 0 | oranžna polno
f: 100*1.1283792*sqrt(x)*exp(-(x)/(0.008314*(373.15)))/((0.008314*(373.15))*sqrt((0.008314*(373.15)))) | siva črtkano
f: 100*1.1283792*sqrt(x)*exp(-(x)/(0.008314*(T+273.15)))/((0.008314*(T+273.15))*sqrt((0.008314*(T+273.15)))) | modra
črta: a; 0 -> a; 12,5 | črtkano
napis: a; 14,5 | E_a = {a} | desno
napis: 39; 20,5 | enough energy: {100*(((1/(1+0.3275911*sqrt(a/(0.008314*(T+273.15)))))*(0.254829592+(1/(1+0.3275911*sqrt(a/(0.008314*(T+273.15)))))*(-0.284496736+(1/(1+0.3275911*sqrt(a/(0.008314*(T+273.15)))))*(1.421413741+(1/(1+0.3275911*sqrt(a/(0.008314*(T+273.15)))))*(-1.453152027+(1/(1+0.3275911*sqrt(a/(0.008314*(T+273.15)))))*1.061405429)))))*exp(-a/(0.008314*(T+273.15)))+1.1283792*sqrt(a/(0.008314*(T+273.15)))*exp(-a/(0.008314*(T+273.15)))):.2} % | levo | oranžna
napis: 39; 17,5 | črtkano: 100 °C | levo | siva
podnapis: At {T} °C and an activation energy of {a} kJ/mol, {100*(((1/(1+0.3275911*sqrt(a/(0.008314*(T+273.15)))))*(0.254829592+(1/(1+0.3275911*sqrt(a/(0.008314*(T+273.15)))))*(-0.284496736+(1/(1+0.3275911*sqrt(a/(0.008314*(T+273.15)))))*(1.421413741+(1/(1+0.3275911*sqrt(a/(0.008314*(T+273.15)))))*(-1.453152027+(1/(1+0.3275911*sqrt(a/(0.008314*(T+273.15)))))*1.061405429)))))*exp(-a/(0.008314*(T+273.15)))+1.1283792*sqrt(a/(0.008314*(T+273.15)))*exp(-a/(0.008314*(T+273.15)))):.2} % of the particles have enough energy.
:::

In the app, move the temperature slider to $100\,^\circ\mathrm{C}$. The blue curve moves onto the dashed one; the area under it stays the same, but the tail grows to $9.18\,\%$, more than double. Then return the temperature to $20\,^\circ\mathrm{C}$ and move $E_\mathrm{a}$ to $20\,\mathrm{kJ/mol}$: the tail almost disappears ($0.09\,\%$). The higher the hill, the smaller the tail and the faster it grows with temperature. For a hill about $50\,\mathrm{kJ/mol}$ high, the tail roughly doubles on heating by $10\,^\circ\mathrm{C}$: this is where the $10\,^\circ\mathrm{C}$ rule comes from.

**Catalyst.** A catalyst is a substance that speeds up a reaction but is not itself used up: it takes part in the reaction and is regenerated at the end. It offers the reaction another path with a lower activation energy, like a lower pass over the hill.

In the energy diagram this is the dashed curve: the top is at $49\,\mathrm{kJ/mol}$ instead of $75\,\mathrm{kJ/mol}$, while the start and end are the same. In the energy distribution picture in the app, move $E_\mathrm{a}$ from $10\,\mathrm{kJ/mol}$ to $6\,\mathrm{kJ/mol}$: the tail grows from $4.19\,\%$ to $17.75\,\%$, even though the temperature is the same.

A catalyst changes neither the final amount of product nor the energy released.

Examples: manganese(IV) oxide $\mathrm{MnO_2}$ speeds up the decomposition of hydrogen peroxide, and platinum in a car's catalytic converter turns poisonous $\mathrm{CO}$ into $\mathrm{CO_2}$ (the reaction takes place on its surface, which is why it is applied there as fine particles); platinum also ignites a mixture of hydrogen and oxygen without a spark. Biological catalysts are called **enzymes**. Catalase in blood lowers the hill for the decomposition of hydrogen peroxide to below $10\,\mathrm{kJ/mol}$; amylase in saliva breaks down starch.

Enzymes are mostly proteins and speed up almost all the reactions in cells. An enzyme is **specific**: the substrate (reactant) binds to the **active site**, which it fits like a key in a lock. That is why amylase breaks down starch but not proteins. The rate rises up to the optimum temperature (about $37\,^\circ\mathrm{C}$ for human enzymes) and then drops steeply: the protein loses its shape. This is **denaturation**, which is usually irreversible, as in a boiled egg. There is an optimum pH too: pepsin in the stomach works at a pH of about $2$, amylase in saliva at about $7$.

**Finally, the symbols.** We write the average rate over a time interval as the change in concentration divided by the time:

$$v = \frac{|\Delta c|}{\Delta t}$$

The unit is $\mathrm{mol/(L \cdot s)}$. As the concentration of a reactant decreases, $\Delta c$ is negative; we write the absolute value so that the rate is positive. When we measure a gas, we simply use the volume per unit time, for example $\mathrm{mL/s}$. Always say which substance you are following: in $\mathrm{Mg + 2\,HCl \rightarrow MgCl_2 + H_2}$ the acid is used up twice as fast (in moles) as hydrogen forms.

The graph shows the measurements from example 2 below: the concentration of the acid falls more and more slowly and approaches $0.75\,\mathrm{mol/L}$, when the magnesium runs out. The dashed step shows $\Delta t = 120\,\mathrm{s}$ and the drop $\Delta c$; the steeper the orange line segment, the greater the average rate. In the first interval the drop is $0.30\,\mathrm{mol/L}$ and the rate is $0.0025\,\mathrm{mol/(L \cdot s)}$. In the app, move the slider for the start of the interval towards $480\,\mathrm{s}$ and watch the segment flatten out: there the rate is only $0.0003\,\mathrm{mol/(L \cdot s)}$.

:::risba graf
opis: Graph of the concentration of the acid against time. The curve falls from 1.50 mol/L more and more gently towards 0.75 mol/L. The orange line segment passes through the points on the curve at the start and end of an interval 120 s long and is extended to the right; the grey dashed horizontal line marks 0.75 mol/L; the dashed step from the first point, horizontally to the right and then down, shows the length of the interval Δt and the drop in concentration Δc. In the app, a slider sets the start of the interval. From {t} s to {t+120} s the concentration falls by {(0.75+0.75*exp(-0.5108256*(t)/120))-(0.75+0.75*exp(-0.5108256*(t+120)/120)):.2} mol/L, and the average rate is {((0.75+0.75*exp(-0.5108256*(t)/120))-(0.75+0.75*exp(-0.5108256*(t+120)/120)))/120:.4} mol/(L·s).
x: 0 .. 720 | 120 | t (s)
y: 0 .. 1,8 | 0,2 | c (mol/L)
višina: 220
drsnik: t | 0 .. 480 | 60 | 0 | start of the interval in seconds
f: (0.75+0.75*exp(-0.5108256*(x)/120)) | modra
črta: t; (0.75+0.75*exp(-0.5108256*(t)/120)) -> t+120; (0.75+0.75*exp(-0.5108256*(t)/120)) -> t+120; (0.75+0.75*exp(-0.5108256*(t+120)/120)) | črtkano
črta: t; (0.75+0.75*exp(-0.5108256*(t)/120)) -> t+240; 2*(0.75+0.75*exp(-0.5108256*(t+120)/120))-(0.75+0.75*exp(-0.5108256*(t)/120)) | oranžna debelo
točka: t; (0.75+0.75*exp(-0.5108256*(t)/120)) | | | oranžna
napis: t+60; (0.75+0.75*exp(-0.5108256*(t)/120)) | Δt | nad
napis: t+120; ((0.75+0.75*exp(-0.5108256*(t)/120))+(0.75+0.75*exp(-0.5108256*(t+120)/120)))/2 | Δc | nad desno
črta: 0; 0,75 -> 720; 0,75 | siva črtkano
napis: 10; 0,75 | 0.75: magnesium runs out | pod desno
točka: t+120; (0.75+0.75*exp(-0.5108256*(t+120)/120)) | | | oranžna
podnapis: From {t} s to {t+120} s: drop {(0.75+0.75*exp(-0.5108256*(t)/120))-(0.75+0.75*exp(-0.5108256*(t+120)/120)):.2} mol/L, rate {((0.75+0.75*exp(-0.5108256*(t)/120))-(0.75+0.75*exp(-0.5108256*(t+120)/120)))/120:.4} mol/(L·s).
:::

## Rešeni primeri

### Example 1: ribbon or powder

We put equal masses of magnesium into the same acid. The ribbon gives $45\,\mathrm{mL}$ of hydrogen in $30\,\mathrm{s}$, the powder the same volume in $9\,\mathrm{s}$. What are the average rates of hydrogen formation, and how many times faster is the reaction with the powder?

**Podatki:** $V = 45\,\mathrm{mL}$, $t_\mathrm{strip} = 30\,\mathrm{s}$ (ribbon), $t_\mathrm{powder} = 9\,\mathrm{s}$ (powder), same mass and acid
**Iščemo:** the rates $v_\mathrm{strip}$, $v_\mathrm{powder}$ and their ratio

:::formula
$v = \dfrac{V}{t}$ (volume of gas per unit time)
:::

**Rešitev:**

1. Ribbon: $v_\mathrm{strip} = \dfrac{45\,\mathrm{mL}}{30\,\mathrm{s}} = 1.5\,\mathrm{mL/s}$, because the rate tells you the volume of gas per second.
2. Powder: $v_\mathrm{powder} = \dfrac{45\,\mathrm{mL}}{9\,\mathrm{s}} = 5\,\mathrm{mL/s}$; the same volume in a shorter time means a greater rate.
3. Ratio: $\dfrac{5}{1.5} \approx 3.3$; the reason is the larger surface area of the powder, since the mass is the same.
4. Answer: the ribbon gives $1.5\,\mathrm{mL/s}$ of hydrogen and the powder $5\,\mathrm{mL/s}$, so the reaction with the powder is about $3.3$ times faster.

### Example 2: the rate decreases with time

In the reaction of magnesium with hydrochloric acid we measure the concentration of the acid. At the start it is $1.50\,\mathrm{mol/L}$, after $120\,\mathrm{s}$ it is $1.20\,\mathrm{mol/L}$, and after a further $120\,\mathrm{s}$ it is $1.02\,\mathrm{mol/L}$. Calculate the average rate at which the acid is used up in both intervals and explain the difference.

**Podatki:** $c_0 = 1.50\,\mathrm{mol/L}$, $c_1 = 1.20\,\mathrm{mol/L}$, $c_2 = 1.02\,\mathrm{mol/L}$, $\Delta t = 120\,\mathrm{s}$ for each interval
**Iščemo:** $v_1$ and $v_2$

:::formula
$v = \dfrac{|\Delta c|}{\Delta t}$
:::

**Rešitev:**

1. First interval: $|\Delta c| = 1.50 - 1.20 = 0.30$, that is $0.30\,\mathrm{mol/L}$; we subtract the final value from the initial one because we want to know how much acid was used up.
2. $v_1 = \dfrac{0.30\,\mathrm{mol/L}}{120\,\mathrm{s}} = 0.0025\,\mathrm{mol/(L \cdot s)}$; we divide by the length of the interval because the rate tells you the amount used up per second.
3. Second interval: $|\Delta c| = 1.20 - 1.02 = 0.18$, that is $0.18\,\mathrm{mol/L}$.
4. $v_2 = \dfrac{0.18\,\mathrm{mol/L}}{120\,\mathrm{s}} = 0.0015\,\mathrm{mol/(L \cdot s)}$.
5. The rate dropped for two reasons: there is less acid (fewer collisions per second) and there is less magnesium, so its surface area is smaller too.
6. Answer: in the first two minutes the acid is used up at a rate of $0.0025\,\mathrm{mol/(L \cdot s)}$, in the next two at only $0.0015\,\mathrm{mol/(L \cdot s)}$.

### Example 3: the singer and the effervescent tablet

Before a concert, the singer Ana prepares an effervescent tablet. In water at $20\,^\circ\mathrm{C}$ the fizzing lasts $80\,\mathrm{s}$. Use the $10\,^\circ\mathrm{C}$ rule to estimate: (a) how long it would fizz in water at $40\,^\circ\mathrm{C}$; (b) how warm the water would have to be for the tablet to dissolve in $10\,\mathrm{s}$. (c) Check the rule with an experiment for doing at home (Scientific American, “Carbonation Countdown”): an effervescent Alka-Seltzer tablet mostly disappears in $2$ to $3$ minutes in ice water, and in $20$ to $30\,\mathrm{s}$ in hot tap water. The article does not give the temperatures; take about $0\,^\circ\mathrm{C}$ and about $50\,^\circ\mathrm{C}$.

**Podatki:** $T_1 = 20\,^\circ\mathrm{C}$, $t_1 = 80\,\mathrm{s}$, $T_2 = 40\,^\circ\mathrm{C}$, required time $t_3 = 10\,\mathrm{s}$; experiment: $2$ to $3\,\mathrm{min}$ (about $0\,^\circ\mathrm{C}$), $20$ to $30\,\mathrm{s}$ (about $50\,^\circ\mathrm{C}$)
**Iščemo:** the time $t_2$, the temperature $T_3$ and a comparison of the rule with the experiment

:::formula
For every $+10\,^\circ\mathrm{C}$ the rate roughly doubles, so the time halves.
:::

**Rešitev:**

1. From $20\,^\circ\mathrm{C}$ to $40\,^\circ\mathrm{C}$ there are two steps of $10\,^\circ\mathrm{C}$, so the rate increases $2 \cdot 2 = 4$ times.
2. The time is inversely proportional to the rate: $t_2 = \dfrac{80\,\mathrm{s}}{4} = 20\,\mathrm{s}$.
3. For (b): the time must become $\dfrac{80\,\mathrm{s}}{10\,\mathrm{s}} = 8$ times shorter.
4. $8 = 2 \cdot 2 \cdot 2$, so we need three doublings, which is $3 \cdot 10\,^\circ\mathrm{C} = 30\,^\circ\mathrm{C}$ more.
5. $T_3 = 20\,^\circ\mathrm{C} + 30\,^\circ\mathrm{C} = 50\,^\circ\mathrm{C}$.
6. For (c): a difference of $50\,^\circ\mathrm{C}$ is five steps, so the rule would predict fizzing that is $2 \cdot 2 \cdot 2 \cdot 2 \cdot 2 = 32$ times faster.
7. With the middle values $150\,\mathrm{s}$ and $25\,\mathrm{s}$, the experiment gives $\dfrac{150\,\mathrm{s}}{25\,\mathrm{s}} = 6$ times faster, much less than $32$ times: about $1.4$ times for every $10\,^\circ\mathrm{C}$ instead of $2$ times.
8. Answer: by the rule, the tablet would fizz for about $20\,\mathrm{s}$ at $40\,^\circ\mathrm{C}$, and for $10\,\mathrm{s}$ we would need about $50\,^\circ\mathrm{C}$. The experiment shows that for an effervescent tablet the rule overestimates the effect of temperature: about $6$ times instead of $32$ times. The $10\,^\circ\mathrm{C}$ rule is a rough estimate, not a law.

### Example 4: your turn – platinum and hydrogen peroxide

For the decomposition of hydrogen peroxide, measurements gave an activation energy of about $75\,\mathrm{kJ/mol}$ without a catalyst and about $49\,\mathrm{kJ/mol}$ with platinum. The decomposition releases $98\,\mathrm{kJ/mol}$. We put $0.5\,\mathrm{g}$ of platinum into a peroxide solution. (a) By how much does platinum lower the energy hill? (b) How much energy is released with platinum? (c) How much platinum is in the container after the reaction? (d) Why is the reaction with platinum faster, even though the same amount of energy is released? (e) From the energy distribution picture, read off the fractions in the tail at $20\,^\circ\mathrm{C}$ for $E_\mathrm{a} = 10\,\mathrm{kJ/mol}$ and $6\,\mathrm{kJ/mol}$. How many times larger does the tail become?

**Podatki:** $E_\mathrm{a} = 75\,\mathrm{kJ/mol}$ without a catalyst, $E_\mathrm{a} = 49\,\mathrm{kJ/mol}$ with platinum, energy released $98\,\mathrm{kJ/mol}$, $m(\mathrm{Pt}) = 0.5\,\mathrm{g}$
**Iščemo:** the lowering of the hill, the energy released with platinum, the mass of platinum after the reaction, the reason for the greater rate, and the increase in the tail

:::formula
The lowering of the hill is the difference between the activation energies. A catalyst does not move the reactants and products on the energy hill and is not used up.
:::

**Rešitev:**

1. In the energy hill picture, the curves differ only in the height of the top; the start and end are the same.
2. Calculate the difference between the tops and answer (b), (c), (d) and (e) too:

:::premisli
What is $75\,\mathrm{kJ/mol} - 49\,\mathrm{kJ/mol}$? What does not change with a catalyst? What is the ratio of the two tails?
---
$75 - 49 = 26$: platinum lowers the hill by $26\,\mathrm{kJ/mol}$. The same amount is released, $98\,\mathrm{kJ/mol}$, because the reactants and products stay at the same heights. There is still $0.5\,\mathrm{g}$ of platinum, because a catalyst is not used up. The reaction is faster because, with a lower top at the same temperature, a much larger fraction of particles have enough energy. The picture shows this for a low hill: the tail grows from $4.19\,\%$ to $17.75\,\%$, which is $\dfrac{17.75}{4.19} \approx 4.2$ times, although the hill is lowered by only $4\,\mathrm{kJ/mol}$.
:::

## Pogoste napake

- **“Every collision is a reaction.”** If this were true, a mixture of hydrogen and oxygen would explode by itself. Only a collision with an energy of at least $E_\mathrm{a}$ and the right orientation is successful.
- **“Heat helps only because there are more collisions.”** At $+10\,^\circ\mathrm{C}$ there are only about $2\,\%$ more collisions, yet the rate doubles. What matters is that more particles have enough energy.
- **“The catalyst is used up” or “a catalyst gives more product”.** The catalyst is regenerated at the end; the same amount of product forms, only sooner.
- **“Heating lowers the hill” or “a catalyst gives the particles more energy”.** It is exactly the other way round: heating increases the energy of the particles while the hill stays the same; a catalyst lowers the hill while the energy of the particles stays the same.
- **“The rate is the same all the time.”** As the reactants are used up, the concentration of the dissolved ones falls, and there is less and less of the solid reactant and its surface. The reaction therefore slows down.

## Povzetek

- A reaction takes place only in a successful collision: enough energy (at least the activation energy $E_\mathrm{a}$) and the right orientation.
- The rate of reaction is the change in concentration (or in the amount of product) over time: $v = \dfrac{|\Delta c|}{\Delta t}$, unit $\mathrm{mol/(L \cdot s)}$.
- The rate is increased by a higher concentration, a higher temperature, a more finely divided solid and a catalyst; it also depends on the nature of the substance.
- The $10\,^\circ\mathrm{C}$ rule: the rate roughly doubles, because the fraction of particles with enough energy grows.
- A catalyst lowers the activation energy, is not used up, and changes neither the products nor the energy released.

## Drugače: Z analogijo

Think of a piano key. If you press it very gently, the hammer does not reach the string and there is no note. To get a note, you must press hard enough: this is the activation energy.

- **A higher temperature** is like a pianist who plays harder: many more presses exceed the threshold, although there are not many more of them.
- **A catalyst** is like a lighter piano action: the hammer reaches the string even with a gentler press.

## Drugače: Iz vsakdanjega življenja

- **Fridge:** at $4\,^\circ\mathrm{C}$ the reactions that make food go off take place several times more slowly than at room temperature.
- **Making a fire:** a log is hard to light, kindling catches fire quickly, and sawdust or flour in the air can even explode.
- **Wound:** hydrogen peroxide foams on a wound because catalase in the blood speeds up its decomposition.

## Preveri se

? From the energy diagram, read off the activation energy of the reaction with a catalyst.
:::risba graf
opis: Energy diagram of a reaction with a grid line every 20 kJ/mol. The reactants are at a height of 20 kJ/mol, the products at −60 kJ/mol. The solid curve has its top at 120 kJ/mol, and the dashed curve with its top at 60 kJ/mol belongs to the same reaction with a catalyst.
x: 0 .. 10 | 10 | progress of reaction
y: -120 .. 140 | 20 | energy (kJ/mol)
višina: 240
f: 20 | modra | 0 .. 2
f: 20+100*(1-cos(pi*(x-2)/3))/2 | modra | 2 .. 5
f: 120-180*(1-cos(pi*(x-5)/3))/2 | modra | 5 .. 8
f: -60 | modra | 8 .. 10
f: 20+40*(1-cos(pi*(x-2)/3))/2 | oranžna črtkano | 2 .. 5
f: 60-120*(1-cos(pi*(x-5)/3))/2 | oranžna črtkano | 5 .. 8
napis: 0,2; 8 | reactants | desno
napis: 9,8; -72 | products | levo
napis: 0,2; -88 | solid: without catalyst | desno
napis: 0,2; -108 | dashed: with catalyst | desno | oranžna
:::
= 40 kJ/mol | 2
~ 60 | You read the height of the top from zero. The activation energy is measured from the level of the reactants, which are at $20\,\mathrm{kJ/mol}$.
~ 100 | This is the activation energy without a catalyst (the solid curve).
~ 80 | This is the energy released, the difference between the reactants and the products. A catalyst does not change it.
> The activation energy is the height of the top above the reactants. The dashed curve has its top at $60\,\mathrm{kJ/mol}$ and the reactants are at $20\,\mathrm{kJ/mol}$: $60 - 20 = 40$, so $40\,\mathrm{kJ/mol}$.

? We put equal masses of magnesium into hydrochloric acid. Arrange the experiments from the fastest to the slowest reaction.
1. powder, $2\,\mathrm{mol/L}$, $40\,^\circ\mathrm{C}$
2. powder, $2\,\mathrm{mol/L}$, $20\,^\circ\mathrm{C}$
3. powder, $1\,\mathrm{mol/L}$, $20\,^\circ\mathrm{C}$
4. ribbon, $1\,\mathrm{mol/L}$, $20\,^\circ\mathrm{C}$
> Each experiment loses one advantage compared with the one before: first the higher temperature, then the higher concentration, and finally the larger surface area of the powder.

? What happens if we heat the reaction mixture by $10\,^\circ\mathrm{C}$ and everything else stays the same?
- There are about twice as many collisions, so the reaction is twice as fast.
~ The particles are only about $2\,\%$ faster, so there are only slightly more collisions.
+ The fraction of particles with an energy of at least $E_\mathrm{a}$ grows a lot, so there are many more successful collisions.
- The activation energy decreases.
~ The height of the hill is a property of the reaction. It is lowered by a catalyst, not by heating.
- Every collision becomes successful.
~ Even at a higher temperature, most particles have too little energy.
> Heating does not lower the hill and hardly increases the number of collisions. It enlarges the tail of particles with enough energy.

? The concentration of a reactant is $0.80\,\mathrm{mol/L}$ at the start, $0.50\,\mathrm{mol/L}$ after $60\,\mathrm{s}$, and $0.32\,\mathrm{mol/L}$ after $120\,\mathrm{s}$. What is the average rate of reaction in the second minute?
= 0.0030 mol/(L·s) | 0.0001
~ 0.0050 | This is the rate in the first minute. The rate is not the same all the time.
~ 0.18 | This is only the change in concentration in the second minute. The rate is the change divided by the time.
~ 0.0040 | This is the average over both minutes together. The question asks only about the second minute.
> In the second minute $|\Delta c| = 0.50 - 0.32 = 0.18$, so $v = \dfrac{0.18\,\mathrm{mol/L}}{60\,\mathrm{s}} = 0.0030\,\mathrm{mol/(L \cdot s)}$.

? We add a catalyst to a reaction while the temperature stays the same. What happens?
- The particles get more energy, so more of them get over the hill.
~ The energy of the particles is set by the temperature. A catalyst lowers the hill, while the particles stay just as fast.
- More product forms.
~ A catalyst does not change how much product forms. We just get the same amount sooner.
+ The activation energy decreases, so there are more successful collisions.
- The catalyst is used up like a reactant.
~ A reactant is used up. A catalyst takes part in the reaction and is regenerated at the end.
> A catalyst offers a path with a lower top; the start and end stay the same.

? A reaction at $20\,^\circ\mathrm{C}$ lasts $120\,\mathrm{s}$. Roughly how many seconds does it last at $50\,^\circ\mathrm{C}$ if the $10\,^\circ\mathrm{C}$ rule holds?
= 15 s | 0.5
~ 40 | You counted three steps of $10\,^\circ\mathrm{C}$ as a reaction three times as fast. Each step doubles the rate: $2 \cdot 2 \cdot 2 = 8$.
~ 30 | This is only two doublings, but three are needed.
~ 360 | At a higher temperature the reaction is faster, so it takes less time, not more.
> Three steps of $10\,^\circ\mathrm{C}$ mean a rate $8$ times greater, so the time is $\dfrac{120\,\mathrm{s}}{8} = 15\,\mathrm{s}$.

? We boil a solution of amylase from saliva, cool it to $37\,^\circ\mathrm{C}$ and add starch. What do we observe?
- The starch is broken down faster than before.
~ The heat has permanently changed the shape of the enzyme, and it does not work any better once cooled.
- The starch is broken down just as fast, because a catalyst is not used up.
~ An enzyme is not used up in the reaction, but boiling destroys it.
+ The starch is hardly broken down at all, because the enzyme is denatured.
- Amylase now breaks down proteins.
~ An enzyme is specific, and a denatured one no longer works.
> Boiling irreversibly changes the shape of the active site, so starch no longer binds to it.

:::simboli
v | rate of reaction | v = \frac{\lvert \Delta c \rvert}{\Delta t} | mol/(L s) | when measuring a gas v = V : t, in mL/s
c | amount concentration | | mol/L | Δc is negative for a reactant and positive for a product
m | mass | | g
t | time | | s | in examples 1 and 3 the duration of the reaction
T | temperature | | ^\circ\mathrm{C}
V | volume of gas formed | | mL
E_\mathrm{a} | activation energy | | kJ/mol | height of the energy hill above the reactants
\Delta H | enthalpy of reaction | | kJ/mol | negative when energy is released
:::
