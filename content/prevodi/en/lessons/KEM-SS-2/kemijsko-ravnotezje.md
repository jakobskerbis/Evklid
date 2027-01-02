---
izvirnik: 5ca30c16c524
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Luka is helping his grandfather restore a stone house in the Karst region. They need lime for the mortar. People used to burn it themselves: in a lime kiln, a large stone furnace, limestone was heated for several days at $900\,^\circ\mathrm{C}$ or more. Carbon dioxide leaves the stone, and quicklime is left behind:

$$\mathrm{CaCO_3} \rightleftharpoons \mathrm{CaO} + \mathrm{CO_2}$$

Luka has a suggestion: “We ought to seal the kiln airtight. The heat would stay inside and all the stone would turn into lime sooner.” His grandfather shakes his head: “In a closed kiln you would be left with almost nothing but stone.”

Who is right? The hint is the double arrow in the equation: it means that the reaction goes in both directions (we call it a **reversible** reaction): limestone breaks down, and quicklime binds carbon dioxide back again. Chemical equilibrium tells us where such a reaction comes to a halt. We will settle Luka's claim in example 3.

## Razlaga

**1. An experiment in a closed container.** Let us start with a reaction in which all the substances are gases. We put hydrogen and iodine vapour into a closed container at constant temperature, each with a concentration of $1.00\,\mathrm{mol/L}$. Hydrogen iodide forms:

$$\mathrm{H_2} + \mathrm{I_2} \rightleftharpoons 2\,\mathrm{HI}$$

We measure the concentrations at several moments. The last column is the ratio $\dfrac{c(\mathrm{HI})^2}{c(\mathrm{H_2}) \cdot c(\mathrm{I_2})}$; the square is there because two HI molecules appear in the equation.

| time (min) | $\mathrm{H_2}$, $\mathrm{I_2}$ | HI | ratio |
|---|---|---|---|
| $0$ | $1.00$ | $0$ | $0$ |
| $10$ | $0.60$ | $0.80$ | $1.8$ |
| $20$ | $0.40$ | $1.20$ | $9$ |
| $40$ | $0.25$ | $1.50$ | $36$ |
| $120$ | $0.20$ | $1.60$ | $64$ |

The concentrations are in $\mathrm{mol/L}$; the numbers are a rounded school example. The graph shows the same values: the curves level off after about $60$ minutes.

:::risba graf
opis: Graph of concentrations against time from 0 to 120 minutes. The concentration of hydrogen and iodine falls from 1.00 mol/L and levels off at 0.20 mol/L. The concentration of hydrogen iodide rises from 0 and levels off at 1.60 mol/L. Points at 20 minutes are marked: 0.40 mol/L for hydrogen and iodine and 1.20 mol/L for hydrogen iodide. The curve for hydrogen and iodine is dashed.
x: 0 .. 140 | 20 | t (min)
y: 0 .. 1,8 | 0,2 | c (mol/L)
f: 0.2 + 0.8*2^(-x/10) | oranžna črtkano | 0 .. 120
f: 1.6 - 1.6*2^(-x/10) | modra | 0 .. 120
točka: 20; 0,4 | 0,40 | nad desno | oranžna
točka: 20; 1,2 | 1,20 | pod desno | modra
napis: 80; 1,6 | HI | nad | modra
napis: 80; 0,2 | hydrogen and iodine | nad | oranžna
:::

As HI forms, the concentration of the reactants falls and the forward reaction (the formation of HI) slows down, since there are fewer and fewer collisions of $\mathrm{H_2}$ with $\mathrm{I_2}$. At the same time there is more and more HI, so the reverse reaction, the breakdown of HI back into $\mathrm{H_2}$ and $\mathrm{I_2}$, happens more and more often.

*Hitri preizkus:* how much HI forms when $0.40\,\mathrm{mol/L}$ of hydrogen is used up? ($0.80\,\mathrm{mol/L}$, because one $\mathrm{H_2}$ molecule gives two HI molecules.)

**2. Dynamic equilibrium.** From a certain moment on, the concentrations no longer change. The reaction has not stopped: every second, as many HI molecules form as break down. The state in which the rates of the forward and reverse reactions are equal is called **chemical equilibrium**. As both reactions keep going, the equilibrium is **dynamic**.

*Hitri preizkus:* are the concentrations of $\mathrm{H_2}$ and HI equal at equilibrium? (No: $0.20$ and $1.60\,\mathrm{mol/L}$. It is the rates that are equal.)

:::premisli
A second experiment at the same temperature: at the start $c(\mathrm{H_2}) = 1.00\,\mathrm{mol/L}$ and $c(\mathrm{I_2}) = 2.00\,\mathrm{mol/L}$. At equilibrium we measure $c(\mathrm{H_2}) \approx 0.053\,\mathrm{mol/L}$, $c(\mathrm{I_2}) \approx 1.053\,\mathrm{mol/L}$ and $c(\mathrm{HI}) \approx 1.89\,\mathrm{mol/L}$. Predict the ratio before you calculate it.
---
About $64$ again: $\dfrac{1.89^2}{0.053 \cdot 1.053} \approx 64$. The concentrations are different from those in the first experiment, but the ratio is the same.
:::

**3. The equilibrium constant.** The ratio that is always the same at equilibrium at a given temperature is called the **equilibrium constant** $K$ (in textbooks also $K_c$). Why is it constant?

Suppose that the reaction takes place in one step, through a collision. The rate of the forward reaction is then proportional to the number of collisions of $\mathrm{H_2}$ with $\mathrm{I_2}$, so to the product $c(\mathrm{H_2}) \cdot c(\mathrm{I_2})$. The rate of the reverse reaction is proportional to the number of collisions between two HI molecules, so to $c(\mathrm{HI})^2$.

At equilibrium the rates are equal. With the constants of proportionality $k_1$ and $k_2$ we write this as:

$$k_1 \cdot c(\mathrm{H_2}) \cdot c(\mathrm{I_2}) = k_2 \cdot c(\mathrm{HI})^2$$

We divide the equation:

$$\frac{c(\mathrm{HI})^2}{c(\mathrm{H_2}) \cdot c(\mathrm{I_2})} = \frac{k_1}{k_2}$$

The right-hand side is constant at a given temperature, and this is $K$. Most reactions take place in several steps; measurements confirm that the expression for $K$ holds for them too.

For the general reaction

$$a\,\mathrm{A} + b\,\mathrm{B} \rightleftharpoons x\,\mathrm{C} + y\,\mathrm{D}$$

we write it with the equilibrium concentrations. We denote these with square brackets: $[\mathrm{HI}]$ is $c(\mathrm{HI})$ at equilibrium.

$$K = \frac{[\mathrm{C}]^x \cdot [\mathrm{D}]^y}{[\mathrm{A}]^a \cdot [\mathrm{B}]^b}$$

The products are in the numerator, the reactants in the denominator, and the stoichiometric coefficients become exponents. If we write the equation the other way round, $2\,\mathrm{HI} \rightleftharpoons \mathrm{H_2} + \mathrm{I_2}$, the fraction is turned upside down too: the constant is $\dfrac{1}{64}$. $K$ changes only if we change the temperature.

*Hitri preizkus:* write down $K$ for $\mathrm{N_2} + 3\,\mathrm{H_2} \rightleftharpoons 2\,\mathrm{NH_3}$. ($K = \dfrac{[\mathrm{NH_3}]^2}{[\mathrm{N_2}] \cdot [\mathrm{H_2}]^3}$.)

**4. What the size of $K$ tells you.** Let us take the simplest reaction $\mathrm{A} \rightleftharpoons \mathrm{B}$ with $K = \dfrac{[\mathrm{B}]}{[\mathrm{A}]}$. The picture shows what fraction of the substance is in the form A at equilibrium and what fraction in the form B. At $K = 10$ there is ten times as much product as reactant: the fractions are $0.09$ and $0.91$. In the app, use the slider below the picture to change $K$ from $0.01$ to $100$. Watch at which $K$ the bars are equal and when one of them almost disappears. The fractions apply to this equation; for HI with $K = 64$, the fraction of HI in the first experiment is $0.80$ ($1.60$ out of a total of $2.00\,\mathrm{mol/L}$).

:::risba graf
opis: Two bars for the equilibrium of the reaction A ⇌ B. The left bar shows the fraction of reactant A, the right bar the fraction of product B. In the app, a slider changes the equilibrium constant K from 0.01 to 100. The chosen value is K = {exp(2.302585*n)}: the fraction of A is {1/(1+exp(2.302585*n))}, the fraction of B is {1 - 1/(1+exp(2.302585*n))}.
x: 0 .. 4 | 1 | substance
y: 0 .. 1,2 | 0,25 | fraction
oznake: ne
oznakax: 1 | reactant A
oznakax: 3 | product B
oznakay: 0,5 | 0,5
oznakay: 1 | 1
drsnik: n | -2 .. 2 | 1 | 1 | power of ten of the constant K
pravokotnik: 0.5; 0 .. 1.5; 1/(1+10^n) | oranžna polno
pravokotnik: 2.5; 0 .. 3.5; 1 - 1/(1+10^n) | modra polno
napis: 1; 1/(1+exp(2.302585*n)) | {1/(1+exp(2.302585*n))} | nad
napis: 3; 1 - 1/(1+exp(2.302585*n)) | {1 - 1/(1+exp(2.302585*n))} | nad
podnapis: K = {exp(2.302585*n)}: the fraction of A is {1/(1+exp(2.302585*n))}, the fraction of B is {1 - 1/(1+exp(2.302585*n))}
:::

So a large $K$ (for example $10^5$) means that there are almost only products at equilibrium; a small $K$ (for example $10^{-5}$) means that there are almost only reactants. In the reaction $\mathrm{A} \rightleftharpoons \mathrm{B}$, at $K = 1$ there is the same amount of both. $K$ says nothing about how quickly we reach equilibrium.

**5. What if we disturb the equilibrium?** Let us go back to the first experiment at equilibrium ($0.20$; $0.20$; $1.60$) and add hydrogen, so that $c(\mathrm{H_2})$ rises to $0.40\,\mathrm{mol/L}$. At that moment the ratio is only

$$\frac{1.60^2}{0.40 \cdot 0.20} = 32$$

which is less than $K = 64$. We denote the ratio with the current concentrations by $Q$ (the reaction quotient); the simulation below displays it. The system is no longer at equilibrium. The forward reaction is now faster than the reverse one, so HI forms until the ratio reaches $64$ again.

The picture shows this change: up to the tenth minute the mixture is at equilibrium, then we add $0.2\,\mathrm{mol/L}$ of hydrogen. The concentration of hydrogen (solid line) jumps to $0.40$ and then falls to $0.338\,\mathrm{mol/L}$; iodine (dashed line) falls to $0.138$, and HI rises to $1.725\,\mathrm{mol/L}$. So only part of the added hydrogen is used up. In the app, use the slider to change the amount of hydrogen added. Notice that hydrogen never returns to $0.20$ and that the ratio at the end is always about $64$ (the values are rounded).

:::risba graf
opis: Graph of concentrations against time from 0 to 40 minutes. Up to the tenth minute the mixture is at equilibrium: hydrogen and iodine 0.20 mol/L, hydrogen iodide 1.60 mol/L. In the tenth minute we add hydrogen; in the app, a slider changes the amount added from 0.1 to 0.8 mol/L. The chosen value is {d} mol/L: hydrogen jumps to {0.2+d:.2} and then falls to {0.2+d-((32+64*d)-sqrt((32+64*d)*(32+64*d)-3072*d))/120:.3} mol/L, iodine falls to {0.2-((32+64*d)-sqrt((32+64*d)*(32+64*d)-3072*d))/120:.3} mol/L, and hydrogen iodide rises to {1.6+((32+64*d)-sqrt((32+64*d)*(32+64*d)-3072*d))/60:.3} mol/L. At the end the ratio is about 64 again. Hydrogen is drawn with a solid line, iodine with a dashed one; the point at the end marks the new equilibrium concentration of hydrogen.
x: 0 .. 50 | 10 | t (min)
y: 0 .. 2,2 | 0,2 | c (mol/L)
višina: 380
drsnik: d | 0,1 .. 0,8 | 0,1 | 0,2 | hydrogen added in mol/L
f: 0.2 | oranžna | 0 .. 10
f: 0.2 | zelena črtkano | 0 .. 10
f: 1.6 | modra | 0 .. 10
črta: 10; 0.2 -> 10; 0.2+d | oranžna
f: 0.2+d-((32+64*d)-sqrt((32+64*d)^2-3072*d))/120*(1-2^(-(x-10)/4)) | oranžna | 10 .. 40
f: 0.2-((32+64*d)-sqrt((32+64*d)^2-3072*d))/120*(1-2^(-(x-10)/4)) | zelena črtkano | 10 .. 40
f: 1.6+((32+64*d)-sqrt((32+64*d)^2-3072*d))/60*(1-2^(-(x-10)/4)) | modra | 10 .. 40
napis: 40; 1.6+((32+64*d)-sqrt((32+64*d)^2-3072*d))/60 | HI | desno | modra
napis: 4; 0,2 | H_2, I_2 | nad | oranžna
točka: 40; 0.2+d-((32+64*d)-sqrt((32+64*d)^2-3072*d))/120 | | nad | oranžna
napis: 27; 0.2+d+0.1 | H_2: {0.2+d-((32+64*d)-sqrt((32+64*d)*(32+64*d)-3072*d))/120:.3} | nad | oranžna
napis: 40; max(0.2-((32+64*d)-sqrt((32+64*d)^2-3072*d))/120, 0.1) | I_2 | desno | zelena
črta: 10; 0 -> 10; 2,2 | siva črtkano
napis: 10; 2,05 | we add H_2 | desno
podnapis: We add {d} mol/L of hydrogen. New equilibrium: hydrogen {0.2+d-((32+64*d)-sqrt((32+64*d)*(32+64*d)-3072*d))/120:.3}, iodine {0.2-((32+64*d)-sqrt((32+64*d)*(32+64*d)-3072*d))/120:.3}, HI {1.6+((32+64*d)-sqrt((32+64*d)*(32+64*d)-3072*d))/60:.3} mol/L; the ratio is about 64.
:::

*Hitri preizkus:* after hydrogen is added, why does the concentration of iodine fall too, although we did not remove any? (Because it is used up together with hydrogen when HI forms.)

:::premisli
What would happen if we kept removing HI from the equilibrium mixture? In which direction would the reaction go, and what would happen to $K$?
---
The reaction would go in the direction that forms HI, because the ratio would fall below $64$. $K$ stays $64$, because the temperature has not changed.
:::

**6. Le Chatelier's principle.** Let us generalise this example: *if we change the conditions of a system at equilibrium, the equilibrium shifts in the direction that partly cancels out this change.*

- **Concentration:** if we add a substance, the system uses it up; if we remove a substance, the system makes it. Solids are an exception: more limestone in the kiln does not shift the equilibrium.
- **Pressure (for gases):** if we compress the container, the equilibrium shifts to the side with fewer gas molecules. Check with the ratio: we compress the mixture $2\,\mathrm{NO_2} \rightleftharpoons \mathrm{N_2O_4}$ with $K = 8$, $[\mathrm{NO_2}] = 0.050$ and $[\mathrm{N_2O_4}] = 0.020\,\mathrm{mol/L}$ to half its volume. The concentrations double to $0.10$ and $0.040\,\mathrm{mol/L}$, but the ratio is only $\dfrac{0.040}{0.10^2} = 4$, less than $8$: the reaction goes forward, towards one molecule instead of two. In $\mathrm{H_2} + \mathrm{I_2} \rightleftharpoons 2\,\mathrm{HI}$ there are two molecules on each side; the ratio does not change on compression, so pressure has no effect.
- **Temperature:** heating favours the endothermic direction (the one that uses heat), cooling the exothermic one (the one that releases heat). Think of heat as a reactant of the endothermic direction: if you add it, the system uses it up. This is the only change that also changes the value of $K$ (example 3).
- **Catalyst:** it speeds up both directions equally, so it does not shift the equilibrium. We just reach equilibrium sooner.

*Hitri preizkus:* in which direction does $\mathrm{N_2} + 3\,\mathrm{H_2} \rightleftharpoons 2\,\mathrm{NH_3}$ shift if we compress the container? (Forward: there are two gas molecules on that side and four on the left.)

In the simulation “Dynamic equilibrium and Le Chatelier's principle” below, the reaction $2\,\mathrm{NO_2} \rightleftharpoons \mathrm{N_2O_4}$ takes place, which is exothermic in the direction that forms $\mathrm{N_2O_4}$. Press “Add NO₂” and follow both curves on the graph: how much $\mathrm{NO_2}$ is used up and how much $\mathrm{N_2O_4}$ forms. Before you raise the temperature, predict which curve will go up.

**7. Equilibrium at the particle level.** What would you see at equilibrium if you could look among the molecules? The picture shows the first experiment at equilibrium. The concentrations $0.20$; $0.20$ and $1.60\,\mathrm{mol/L}$ are in the ratio $1 : 1 : 8$, so for one $\mathrm{H_2}$ molecule and one $\mathrm{I_2}$ molecule there are eight HI molecules.

:::risba skica
opis: Particle picture of the equilibrium mixture of hydrogen, iodine and hydrogen iodide in a closed container. The container holds one H₂ molecule (two circles labelled H), one I₂ molecule (two circles labelled I) and eight HI molecules (an H circle next to an I circle). The molecules are scattered throughout the container.
območje: 0; 0 .. 11; 7
enota: 28
pravokotnik: 0,2; 0,3 .. 10,8; 6,7 | siva
krog: 1,45; 5,4 | 0,45 | modra
napis: 1,45; 5,4 | H | sredina | modra
krog: 2,35; 5,4 | 0,45 | modra
napis: 2,35; 5,4 | H | sredina | modra
krog: 7,75; 1,6 | 0,45 | oranžna
napis: 7,75; 1,6 | I | sredina | oranžna
krog: 8,65; 1,6 | 0,45 | oranžna
napis: 8,65; 1,6 | I | sredina | oranžna
krog: 4,75; 5,5 | 0,45 | modra
napis: 4,75; 5,5 | H | sredina | modra
krog: 5,65; 5,5 | 0,45 | oranžna
napis: 5,65; 5,5 | I | sredina | oranžna
krog: 8,15; 5,3 | 0,45 | modra
napis: 8,15; 5,3 | H | sredina | modra
krog: 9,05; 5,3 | 0,45 | oranžna
napis: 9,05; 5,3 | I | sredina | oranžna
krog: 0,85; 3,6 | 0,45 | modra
napis: 0,85; 3,6 | H | sredina | modra
krog: 1,75; 3,6 | 0,45 | oranžna
napis: 1,75; 3,6 | I | sredina | oranžna
krog: 2,95; 3,6 | 0,45 | modra
napis: 2,95; 3,6 | H | sredina | modra
krog: 3,85; 3,6 | 0,45 | oranžna
napis: 3,85; 3,6 | I | sredina | oranžna
krog: 6,35; 3,6 | 0,45 | modra
napis: 6,35; 3,6 | H | sredina | modra
krog: 7,25; 3,6 | 0,45 | oranžna
napis: 7,25; 3,6 | I | sredina | oranžna
krog: 8,85; 3,5 | 0,45 | modra
napis: 8,85; 3,5 | H | sredina | modra
krog: 9,75; 3,5 | 0,45 | oranžna
napis: 9,75; 3,5 | I | sredina | oranžna
krog: 1,35; 1,6 | 0,45 | modra
napis: 1,35; 1,6 | H | sredina | modra
krog: 2,25; 1,6 | 0,45 | oranžna
napis: 2,25; 1,6 | I | sredina | oranžna
krog: 4,55; 1,5 | 0,45 | modra
napis: 4,55; 1,5 | H | sredina | modra
krog: 5,45; 1,5 | 0,45 | oranžna
napis: 5,45; 1,5 | I | sredina | oranžna
podnapis: Equilibrium H₂ + I₂ ⇌ 2 HI: 1 molecule of H₂, 1 molecule of I₂ and 8 molecules of HI
:::

As there are two molecules on each side of the equation, the volume of the container cancels in $K$, and the number of particles gives you $K$ directly: $\dfrac{8^2}{1 \cdot 1} = 64$. If you took a “snapshot” a minute later, the number of molecules of each kind would be the same. But they would not be the same molecules: some HI molecules have broken down in the meantime, and an equal number have newly formed. At the particle level, then, equilibrium is a mixture of all the substances in the equation in which the particles keep changing while their numbers stay constant.

**8. Homogeneous and heterogeneous equilibrium.** When all the substances are in the same phase, the equilibrium is **homogeneous**. Examples are $\mathrm{H_2(g)} + \mathrm{I_2(g)} \rightleftharpoons 2\,\mathrm{HI(g)}$ (all gases) and the equilibrium of acetic acid in aqueous solution (everything dissolved). When the substances are in two or more phases, the equilibrium is **heterogeneous**. The lime kiln is an example:

$$\mathrm{CaCO_3(s)} \rightleftharpoons \mathrm{CaO(s)} + \mathrm{CO_2(g)}$$

In the expression for $K$ of a heterogeneous equilibrium we write only gases and dissolved substances. The concentration of a solid (and of a pure liquid) is constant, no matter how much of it there is, so it is already included in $K$. For the lime kiln, therefore, $K = [\mathrm{CO_2}]$.

*Hitri preizkus:* write down $K$ for $\mathrm{C(s)} + \mathrm{CO_2(g)} \rightleftharpoons 2\,\mathrm{CO(g)}$. ($K = \dfrac{[\mathrm{CO}]^2}{[\mathrm{CO_2}]}$; carbon is a solid, so it is not in the expression.)

**9. Equilibria in the environment and in the body.** Equilibrium reactions are not found only in factories (ammonia synthesis) and lime kilns.

*Carbon dioxide in the sea.* $\mathrm{CO_2}$ from the air dissolves in seawater, and the dissolved $\mathrm{CO_2}$ dissolves the limestone (calcium carbonate) in the shells of shellfish and in corals:

$$\mathrm{CaCO_3} + \mathrm{CO_2} + \mathrm{H_2O}$$

$$\rightleftharpoons \mathrm{Ca^{2+}} + 2\,\mathrm{HCO_3^-}$$

More $\mathrm{CO_2}$ in the air means more dissolved $\mathrm{CO_2}$ in the sea. The equilibrium shifts forward and the shells slowly dissolve. The same reaction shapes karst caves: rainwater containing $\mathrm{CO_2}$ dissolves limestone. When water drips from the ceiling of a cave, $\mathrm{CO_2}$ escapes into the air, the equilibrium shifts back and $\mathrm{CaCO_3}$ is deposited. This is how stalactites and stalagmites grow, for example in Postojna Cave.

*Haemoglobin and oxygen.* Red blood cells carry oxygen with haemoglobin (Hb). In simplified form:

$$\mathrm{Hb} + \mathrm{O_2} \rightleftharpoons \mathrm{HbO_2}$$

There is a lot of oxygen in the lungs, so the equilibrium shifts forward and the haemoglobin becomes saturated with oxygen. In the muscles, which use up oxygen, there is little of it, so the equilibrium shifts back and $\mathrm{HbO_2}$ releases oxygen. The same haemoglobin therefore takes up oxygen in the lungs and releases it in the tissues, without a special “switch”: Le Chatelier's principle does the job.

## Rešeni primeri

### Example 1: calculating the constant

For the reaction $2\,\mathrm{NO_2} \rightleftharpoons \mathrm{N_2O_4}$ we measure $[\mathrm{NO_2}] = 0.050\,\mathrm{mol/L}$ and $[\mathrm{N_2O_4}] = 0.020\,\mathrm{mol/L}$ at equilibrium. What is the equilibrium constant?

**Podatki:** $[\mathrm{NO_2}] = 0.050\,\mathrm{mol/L}$, $[\mathrm{N_2O_4}] = 0.020\,\mathrm{mol/L}$
**Iščemo:** $K$

:::formula
$K = \dfrac{[\mathrm{N_2O_4}]}{[\mathrm{NO_2}]^2}$
:::

**Rešitev:**

1. The coefficient in front of $\mathrm{NO_2}$ is $2$, so its concentration is squared.
2. $[\mathrm{NO_2}]^2 = 0.050^2 = 0.0025$.
3. $K = \dfrac{0.020}{0.0025} = 8$.
4. Answer: the equilibrium constant is $8$.

### Example 2: the missing concentration

For $\mathrm{H_2} + \mathrm{I_2} \rightleftharpoons 2\,\mathrm{HI}$ at a given temperature $K = 64$. At equilibrium $[\mathrm{H_2}] = 0.10\,\mathrm{mol/L}$ and $[\mathrm{I_2}] = 0.40\,\mathrm{mol/L}$. What is $[\mathrm{HI}]$?

**Podatki:** $K = 64$, $[\mathrm{H_2}] = 0.10\,\mathrm{mol/L}$, $[\mathrm{I_2}] = 0.40\,\mathrm{mol/L}$
**Iščemo:** $[\mathrm{HI}]$

:::formula
$K = \dfrac{[\mathrm{HI}]^2}{[\mathrm{H_2}] \cdot [\mathrm{I_2}]}$, so $[\mathrm{HI}]^2 = K \cdot [\mathrm{H_2}] \cdot [\mathrm{I_2}]$
:::

**Rešitev:**

1. We express the square of the unknown: $[\mathrm{HI}]^2 = 64 \cdot 0.10 \cdot 0.40 = 2.56$.
2. We take the square root, because the expression contains a square: $[\mathrm{HI}] = \sqrt{2.56} = 1.6$.
3. Answer: at equilibrium $[\mathrm{HI}] = 1.6\,\mathrm{mol/L}$.

### Example 3: Luka's closed lime kiln

Limestone breaks down according to the equation $\mathrm{CaCO_3(s)} \rightleftharpoons \mathrm{CaO(s)} + \mathrm{CO_2(g)}$; the forward reaction is endothermic. In a closed container the breakdown appears to stop when the pressure of $\mathrm{CO_2}$ reaches its equilibrium value: about $22\,\mathrm{kPa}$ at $800\,^\circ\mathrm{C}$ (sources give $22$ to $24\,\mathrm{kPa}$) and about $105\,\mathrm{kPa}$ at $900\,^\circ\mathrm{C}$. Air pressure is $101\,\mathrm{kPa}$. Suppose that Luka's airtight kiln, without a draught, reaches only $800\,^\circ\mathrm{C}$ ($1073\,\mathrm{K}$) and that there are $1000\,\mathrm{L}$ of space for gas between the stones inside it. How much limestone breaks down? Why does all the limestone decompose in an open kiln at $900\,^\circ\mathrm{C}$?

**Podatki:** equilibrium pressure of $\mathrm{CO_2}$: $22\,\mathrm{kPa}$ at $800\,^\circ\mathrm{C}$ and $105\,\mathrm{kPa}$ at $900\,^\circ\mathrm{C}$; air pressure $101\,\mathrm{kPa}$; $T = 1073\,\mathrm{K}$ ($1173\,\mathrm{K}$ at $900\,^\circ\mathrm{C}$), $V = 1000\,\mathrm{L}$, $R = 8.31\,\mathrm{kPa \cdot L/(mol \cdot K)}$, $M(\mathrm{CaCO_3}) = 100\,\mathrm{g/mol}$; the forward reaction is endothermic
**Iščemo:** the mass of limestone that breaks down in the closed kiln; an explanation for the open kiln

:::formula
Le Chatelier's principle: the equilibrium shifts in the direction that partly cancels out the change. The amount of gas comes from the ideal gas equation $pV = nRT$ (as for gases in the first year of secondary school), so $n = \dfrac{pV}{RT}$. Pressure in $\mathrm{kPa}$, volume in $\mathrm{L}$, temperature in $\mathrm{K}$.
:::

The picture shows the equilibrium pressure of $\mathrm{CO_2}$ above limestone at different temperatures. In the app, move the temperature with the slider and find the temperature at which the point first lies above the dashed line for air pressure.

:::risba graf
opis: Graph of the equilibrium pressure of carbon dioxide above limestone against temperature from 700 to 950 degrees Celsius. The curve rises steeply: about 22 kPa at 800 degrees and 105 kPa at 900 degrees. The dashed horizontal line shows the air pressure of 101 kPa. In the app, a slider moves the point along the curve; the chosen temperature is {t} degrees Celsius, and the equilibrium pressure is about {round(22.3*exp(-19556*(1/(t+273.15)-1/1073.15)))} kPa.
x: 700 .. 950 | 50 | temperature (°C)
y: 0 .. 220 | 20 | p (kPa)
drsnik: t | 700 .. 950 | 10 | 800 | temperature in degrees Celsius
f: 22.3*exp(-19556*(1/(x+273.15)-1/1073.15)) | modra
črta: 700; 101 -> 950; 101 | siva črtkano
napis: 790; 101 | air pressure 101 kPa | nad | siva
točka: t; 22.3*exp(-19556*(1/(t+273.15)-1/1073.15)) | | nad | oranžna
napis: 710; 180 | {t} °C: {round(22.3*exp(-19556*(1/(t+273.15)-1/1073.15)))} kPa | desno | oranžna
podnapis: At {t} °C the equilibrium pressure of CO₂ is about {round(22.3*exp(-19556*(1/(t+273.15)-1/1073.15)))} kPa.
:::

**Rešitev:**

1. Limestone and quicklime are solids. The concentration of a solid does not change, so we do not write it in the expression for $K$: $K = [\mathrm{CO_2}]$. At constant temperature the pressure of a gas is proportional to its concentration ($p = cRT$), so at equilibrium the pressure of $\mathrm{CO_2}$ is always the same, no matter how much stone there is. The air in the kiln has no effect on this: only the pressure of $\mathrm{CO_2}$ counts.
2. The closed kiln at $800\,^\circ\mathrm{C}$: $\mathrm{CO_2}$ cannot get out, so it builds up. When its pressure reaches $22\,\mathrm{kPa}$, quicklime binds $\mathrm{CO_2}$ as fast as limestone releases it. No more stone decomposes.
3. How much breaks down by then? $n = \dfrac{22 \cdot 1000}{8.31 \cdot 1073} \approx 2.5\,\mathrm{mol}$. One mole of limestone gives one mole of $\mathrm{CO_2}$, so $2.5 \cdot 100 = 250\,\mathrm{g}$ of limestone breaks down. There are several tonnes of stone in the kiln. Even at $900\,^\circ\mathrm{C}$, the same calculation with $105\,\mathrm{kPa}$ and $1173\,\mathrm{K}$ would give only $10.8\,\mathrm{mol}$, about $1.1\,\mathrm{kg}$ of limestone. Heat that “stays inside” does not help as long as the gas cannot get out.
4. The open kiln: the draught carries $\mathrm{CO_2}$ away, so its pressure stays below the equilibrium value. The system replaces the removed gas, and the equilibrium keeps shifting forward until the limestone runs out.
5. Temperature: heating favours the endothermic direction, which is the breakdown. At about $900\,^\circ\mathrm{C}$ the equilibrium pressure reaches the air pressure of $101\,\mathrm{kPa}$; this is where the curve in the picture crosses the dashed line. $\mathrm{CO_2}$ then pushes the air out by itself and escapes from the kiln. Below this temperature the breakdown goes on only as long as the draught keeps carrying the gas away.
6. Answer: his grandfather is right. In a closed kiln only $250\,\mathrm{g}$ to just over a kilogram of stone breaks down. A lime kiln works because it is open and heated to about $900\,^\circ\mathrm{C}$ or more.

### Example 4: your turn

We put $\mathrm{NO_2}$ with a concentration of $0.20\,\mathrm{mol/L}$ into an empty container. When the equilibrium $2\,\mathrm{NO_2} \rightleftharpoons \mathrm{N_2O_4}$ is established, we measure $[\mathrm{N_2O_4}] = 0.050\,\mathrm{mol/L}$. What is $K$ at this temperature?

**Podatki:** initial $c(\mathrm{NO_2}) = 0.20\,\mathrm{mol/L}$, initial $c(\mathrm{N_2O_4}) = 0$, $[\mathrm{N_2O_4}] = 0.050\,\mathrm{mol/L}$
**Iščemo:** $K$

:::formula
$K = \dfrac{[\mathrm{N_2O_4}]}{[\mathrm{NO_2}]^2}$
:::

**Rešitev:**

1. We do not know the equilibrium $[\mathrm{NO_2}]$ yet. Each $\mathrm{N_2O_4}$ molecule uses up two $\mathrm{NO_2}$ molecules, so $2 \cdot 0.050 = 0.10\,\mathrm{mol/L}$ of $\mathrm{NO_2}$ was used up.
2. What is left is $[\mathrm{NO_2}] = 0.20 - 0.10 = 0.10\,\mathrm{mol/L}$.

| | $\mathrm{NO_2}$ | $\mathrm{N_2O_4}$ |
|---|---|---|
| initial | $0.20$ | $0$ |
| change | $-0.10$ | $+0.050$ |
| equilibrium | $0.10$ | $0.050$ |

3. Substitute into the expression yourself, then check:

:::premisli
Calculate $K$. In example 1 it was $K = 8$. Is the temperature higher or lower this time, given that the formation of $\mathrm{N_2O_4}$ is exothermic?
---
$0.10^2 = 0.01$ and $K = \dfrac{0.050}{0.01} = 5$. This is less than $8$, so there is less product. For an exothermic reaction this happens on heating: the temperature is higher than in example 1.
:::

## Pogoste napake

- **Using a coefficient as a factor.** For $2\,\mathrm{HI}$ we do not write $2 \cdot [\mathrm{HI}]$ but $[\mathrm{HI}]^2$: the coefficient becomes an exponent. Also, do not turn the fraction upside down and do not add the concentrations in the denominator.
- **“At equilibrium the reaction stops and there is the same amount of both.”** The concentrations are constant, but the reactions keep going, just equally fast. It is the *rates* that are equal, not the concentrations: at the end of the table there was eight times as much HI as $\mathrm{H_2}$.
- **“Heating always gives more products, because the reaction goes faster.”** The rate and the position of equilibrium are two different things. Heating speeds up both directions, but it shifts the equilibrium in the endothermic direction. For an exothermic reaction, there are fewer products after heating.
- **“The system cancels out the disturbance completely.”** Only partly: after hydrogen was added, its concentration did not return to $0.20$ but only to $0.34\,\mathrm{mol/L}$.
- **“If I add a reactant, $K$ increases.”** Only the current ratio changes; the system shifts until the ratio is equal to $K$ again. Only temperature changes $K$.

## Povzetek

- Chemical equilibrium is dynamic: the forward and reverse reactions take place equally fast, and the concentrations do not change.
- The equilibrium constant for $a\mathrm{A} + b\mathrm{B} \rightleftharpoons x\mathrm{C} + y\mathrm{D}$: $K = \dfrac{[\mathrm{C}]^x[\mathrm{D}]^y}{[\mathrm{A}]^a[\mathrm{B}]^b}$; products on top, coefficients are exponents, solids are not written.
- Large $K$: products predominate at equilibrium; small $K$: reactants predominate. $K$ depends only on temperature.
- Le Chatelier's principle: a disturbance shifts the equilibrium in the direction that partly cancels it out (concentration, pressure for gases, temperature).
- A catalyst does not shift the equilibrium, it only establishes it faster.
- **Homogeneous** equilibrium: all substances in the same phase; **heterogeneous**: substances in more than one phase, solids are not in $K$.

## Drugače: Na sliki

You can also draw equilibrium using the rates of the two reactions.

:::risba graf
opis: Schematic graph of the rates of two reactions against time. The rate of the forward reaction is greatest at the start and falls. The rate of the reverse reaction starts at zero and rises. The curves approach the same value and from there run together horizontally: the rates are equal, which is equilibrium.
x: 0 .. 60 | 10 | time
y: 0 .. 1,1 | 0,5 | rate
oznake: ne
f: 0.4 + 0.6*2^(-x/8) | modra
f: 0.4 - 0.4*2^(-x/8) | oranžna črtkano
napis: 14; 0,75 | forward reaction | desno | modra
napis: 14; 0,12 | reverse reaction | desno | oranžna
napis: 48; 0,5 | the rates are equal | nad
:::

- The solid curve is the forward reaction. It starts high, because there are many reactants, and falls as they are used up.
- The dashed curve is the reverse reaction. It starts at zero, because there is no product yet, and rises as the product builds up.
- Where the curves merge, there is equilibrium. The rates are not zero, they are just equal. The ratio in the picture is not to scale: in the first experiment the forward rate actually falls to $4\,\%$ of its initial value, because the concentrations of both reactants fall to a fifth.

## Drugače: Bolj natančno

**Reaction quotient.** Comparing $Q$ with $K$ tells you the direction: at $Q < K$ the reaction goes forward, at $Q > K$ it goes back, and at $Q = K$ the system is at equilibrium.

**Temperature and $K$.** For an exothermic reaction $K$ falls on heating, for an endothermic one it rises. That is why, in $2\,\mathrm{NO_2} \rightleftharpoons \mathrm{N_2O_4}$, heating increases the fraction of $\mathrm{NO_2}$.

**What does not appear in $K$.** Just as with solids, we do not write pure liquids in the expression, for example water as a solvent.

**Units.** We divide each concentration by the standard concentration $1\,\mathrm{mol/L}$, so $K$ has no unit.

## Preveri se

? Which statement about chemical equilibrium is correct?
- At equilibrium the concentrations of reactants and products are equal.
~ It is the rates of the two reactions that are equal. The concentrations are constant but generally different.
- At equilibrium both reactions stop.
~ The concentrations do not change because the reactions go equally fast, not because they have stopped.
+ The value of $K$ changes only if we change the temperature.
- After a reactant is added, its concentration returns to its previous value.
~ The system cancels out the disturbance only partly: some of the added reactant remains.
> Adding a substance, compression and a catalyst do not change the value of $K$. Only temperature changes it.

? For $\mathrm{H_2} + \mathrm{I_2} \rightleftharpoons 2\,\mathrm{HI}$ we have $K = 64$. At a certain moment a container holds $c(\mathrm{H_2}) = 0.10$, $c(\mathrm{I_2}) = 0.40$ and $c(\mathrm{HI}) = 1.0\,\mathrm{mol/L}$. Calculate the current ratio $Q$ and think about which direction the reaction will go.
= 25 | 0.5
~ 50 | You used the coefficient $2$ as a factor: $2 \cdot 1.0$. The coefficient becomes an exponent: $1.0^2$.
~ 2 | You added the concentrations in the denominator. Multiply them: $0.10 \cdot 0.40$.
~ 0.04 | The fraction is upside down. The product HI is in the numerator.
~ 64 | This is $K$. You calculate $Q$ from the current concentrations.
> $Q = \dfrac{1.0^2}{0.10 \cdot 0.40} = 25$. This is less than $K = 64$, so the reaction goes forward and HI forms until the ratio reaches $64$. $K$ does not change in the process.

? The graph shows an experiment with the reaction $\mathrm{A} \rightleftharpoons 2\,\mathrm{B}$. Read the equilibrium concentrations from the graph and calculate $K$.
:::risba graf
opis: Graph of the concentrations of substances A and B against time from 0 to 40 minutes. The concentration of A falls from 1.0 mol/L and levels off at 0.25 mol/L. The concentration of B rises from 0 and levels off at 1.5 mol/L. The curves cross after about 4 minutes at 0.67 mol/L. The curve for B is dashed.
x: 0 .. 40 | 10 | t (min)
y: 0 .. 1,75 | 0,25 | c (mol/L)
f: 0.25 + 0.75*2^(-x/5) | oranžna
f: 1.5 - 1.5*2^(-x/5) | modra črtkano
napis: 30; 0,25 | A | nad | oranžna
napis: 30; 1,5 | B | nad | modra
:::
= 9 | 0.1
~ 6 | You forgot the square: $1.5 / 0.25$. The coefficient $2$ becomes an exponent.
~ 12 | You used the coefficient $2$ as a factor: $2 \cdot 1.5 / 0.25$. The coefficient becomes an exponent.
~ 0.1 | The fraction is upside down. The product B is in the numerator.
~ 0.7 | You took the reading where the curves cross. Equilibrium is where the curves level off, not where they cross.
> At equilibrium $[\mathrm{A}] = 0.25$ and $[\mathrm{B}] = 1.5\,\mathrm{mol/L}$, so $K = \dfrac{1.5^2}{0.25} = 9$.

? We add hydrogen to an equilibrium mixture of $\mathrm{H_2}$, $\mathrm{I_2}$ and HI. Arrange the events from cause to effect.
1. The concentration of $\mathrm{H_2}$ rises instantly, and the ratio $Q$ falls below $K$.
2. The forward reaction is faster than the reverse one: HI forms, $\mathrm{H_2}$ and $\mathrm{I_2}$ are used up.
3. The ratio $Q$ rises towards $K$, and the forward reaction slows down.
4. The ratio $Q$ is equal to $K$ again, and the rates are equal.
> The added hydrogen increases the denominator, so $Q < K$. The system responds with the forward reaction until the ratio reaches $K$ again; only part of the added hydrogen is used up in the process.

? A student is solving: $2\,\mathrm{NO_2} \rightleftharpoons \mathrm{N_2O_4}$, $K = 8$, $[\mathrm{NO_2}] = 0.20\,\mathrm{mol/L}$. Step 1: $[\mathrm{N_2O_4}] = K \cdot [\mathrm{NO_2}]^2$. Step 2: the square of $0.20$ is $0.40$. Step 3: $[\mathrm{N_2O_4}] = 8 \cdot 0.40 = 3.2\,\mathrm{mol/L}$. Which step is wrong?
- step 1
~ The expression is rearranged correctly: we multiply $K = \dfrac{[\mathrm{N_2O_4}]}{[\mathrm{NO_2}]^2}$ by $[\mathrm{NO_2}]^2$.
+ step 2
- step 3
~ The multiplication $8 \cdot 0.40$ is correct, but it uses the wrong intermediate result from step 2.
- all the steps are correct
~ The result $3.2\,\mathrm{mol/L}$ is suspiciously large: the square of a number less than $1$ is less than the number itself.
> The student doubled the number instead of squaring it. The correct values are $0.20 \cdot 0.20 = 0.04$ and $[\mathrm{N_2O_4}] = 8 \cdot 0.04 = 0.32\,\mathrm{mol/L}$.

? A factory carries out the synthesis of ammonia $\mathrm{N_2} + 3\,\mathrm{H_2} \rightleftharpoons 2\,\mathrm{NH_3}$; all the substances are gases and the forward reaction is exothermic. What increases the fraction of ammonia in the equilibrium mixture?
- a higher temperature, because the reaction goes faster
~ The rate is not the position of equilibrium. Heating favours the endothermic direction, here the breakdown of ammonia.
- a catalyst
~ A catalyst speeds up both directions equally. Equilibrium is established sooner, but the fraction of ammonia stays the same.
- a larger container
~ In a larger container the pressure is lower, so the equilibrium shifts to the side with more gas molecules, which is back to the left.
+ a higher pressure
> There are four gas molecules on the left and two on the right. Compression shifts the equilibrium to the side with fewer molecules, towards ammonia.

? For the equilibrium $\mathrm{C(s)} + \mathrm{H_2O(g)} \rightleftharpoons \mathrm{CO(g)} + \mathrm{H_2(g)}$ choose the correct statement.
- The equilibrium is homogeneous, $K = \dfrac{[\mathrm{CO}] \cdot [\mathrm{H_2}]}{[\mathrm{C}] \cdot [\mathrm{H_2O}]}$.
~ Carbon is a solid and the other substances are gases: there is more than one phase, so the equilibrium is heterogeneous. We do not write a solid in $K$.
- The equilibrium is homogeneous, $K = \dfrac{[\mathrm{CO}] \cdot [\mathrm{H_2}]}{[\mathrm{H_2O}]}$.
~ The expression is correct but the name is not: as carbon is a solid, the substances are not in the same phase.
+ The equilibrium is heterogeneous, $K = \dfrac{[\mathrm{CO}] \cdot [\mathrm{H_2}]}{[\mathrm{H_2O}]}$.
- The equilibrium is heterogeneous, $K = [\mathrm{CO}] \cdot [\mathrm{H_2}]$.
~ Water is a gas (g) here, not a pure liquid, so it is in the denominator.
> Solid carbon and the gases are in different phases, so the equilibrium is heterogeneous. In $K$ we write only the gases: $\mathrm{CO}$ and $\mathrm{H_2}$ in the numerator, water vapour in the denominator.

? The picture shows the equilibrium mixture for the reaction $\mathrm{X_2} + \mathrm{Y_2} \rightleftharpoons 2\,\mathrm{XY}$ in a closed container. Each molecule in the picture stands for a concentration of $0.10\,\mathrm{mol/L}$. Count the molecules and calculate $K$.
:::risba skica
opis: Particle picture of an equilibrium mixture in a closed container. The container holds two X₂ molecules (two circles labelled X), two Y₂ molecules (two circles labelled Y) and four XY molecules (an X circle next to a Y circle). The molecules are scattered throughout the container.
območje: 0; 0 .. 11; 7
enota: 28
pravokotnik: 0,2; 0,3 .. 10,8; 6,7 | siva
krog: 1,55; 5,4 | 0,45 | modra
napis: 1,55; 5,4 | X | sredina | modra
krog: 2,45; 5,4 | 0,45 | modra
napis: 2,45; 5,4 | X | sredina | modra
krog: 8,75; 2 | 0,45 | modra
napis: 8,75; 2 | X | sredina | modra
krog: 9,65; 2 | 0,45 | modra
napis: 9,65; 2 | X | sredina | modra
krog: 4,85; 5,6 | 0,45 | oranžna
napis: 4,85; 5,6 | Y | sredina | oranžna
krog: 5,75; 5,6 | 0,45 | oranžna
napis: 5,75; 5,6 | Y | sredina | oranžna
krog: 1,75; 1,6 | 0,45 | oranžna
napis: 1,75; 1,6 | Y | sredina | oranžna
krog: 2,65; 1,6 | 0,45 | oranžna
napis: 2,65; 1,6 | Y | sredina | oranžna
krog: 8,15; 5,4 | 0,45 | modra
napis: 8,15; 5,4 | X | sredina | modra
krog: 9,05; 5,4 | 0,45 | oranžna
napis: 9,05; 5,4 | Y | sredina | oranžna
krog: 3,15; 3,5 | 0,45 | modra
napis: 3,15; 3,5 | X | sredina | modra
krog: 4,05; 3,5 | 0,45 | oranžna
napis: 4,05; 3,5 | Y | sredina | oranžna
krog: 6,55; 3,6 | 0,45 | modra
napis: 6,55; 3,6 | X | sredina | modra
krog: 7,45; 3,6 | 0,45 | oranžna
napis: 7,45; 3,6 | Y | sredina | oranžna
krog: 5,15; 1,4 | 0,45 | modra
napis: 5,15; 1,4 | X | sredina | modra
krog: 6,05; 1,4 | 0,45 | oranžna
napis: 6,05; 1,4 | Y | sredina | oranžna
:::
= 4 | 0.05
~ 10 | You forgot the square: $0.40 / (0.20 \cdot 0.20)$. The coefficient $2$ in front of XY becomes an exponent.
~ 20 | You used the coefficient $2$ as a factor: $2 \cdot 0.40$. The coefficient becomes an exponent: $0.40^2$.
~ 0.25 | The fraction is upside down. The product XY is in the numerator.
> The picture shows $2$ molecules of $\mathrm{X_2}$, $2$ molecules of $\mathrm{Y_2}$ and $4$ molecules of XY, so $[\mathrm{X_2}] = [\mathrm{Y_2}] = 0.20\,\mathrm{mol/L}$ and $[\mathrm{XY}] = 0.40\,\mathrm{mol/L}$. $K = \dfrac{0.40^2}{0.20 \cdot 0.20} = 4$. There is more product than either reactant, so $K > 1$.

? Haemoglobin binds oxygen: $\mathrm{Hb} + \mathrm{O_2} \rightleftharpoons \mathrm{HbO_2}$. What happens in a muscle that is using a lot of oxygen during a run?
- The equilibrium shifts forward, and haemoglobin binds even more oxygen.
~ That is what happens in the lungs, where there is a lot of oxygen. In the muscle oxygen is scarce, so the equilibrium shifts back.
+ The equilibrium shifts back, and $\mathrm{HbO_2}$ releases oxygen.
- The equilibrium does not shift, because $K$ does not change in the body.
~ $K$ stays the same, but the concentration of oxygen changes. That is why the position of equilibrium shifts.
- Haemoglobin breaks down to release oxygen.
~ Haemoglobin stays whole. It only releases the bound oxygen and takes it up again in the lungs.
> The muscle uses up oxygen, so its concentration is low. By Le Chatelier's principle, the system replaces the oxygen removed: $\mathrm{HbO_2}$ releases it. In the lungs it is the other way round.

<<RACUN
vrednost: 1.6^2/(0.2*0.2) | 64
vrednost: 1.6^2/(0.4*0.2) | 32
vrednost: 0.04/0.1^2 | 4
vrednost: 0.02/0.05^2 | 8
vrednost: sqrt(64*0.1*0.4) | 1.6
vrednost: 22*1000/(8.31*1073) | 2.5
vrednost: 105*1000/(8.31*1173) | 10.8
vrednost: 0.05/0.1^2 | 5
vrednost: 1^2/(0.1*0.4) | 25
vrednost: 1.5^2/0.25 | 9
vrednost: 8*0.2^2 | 0.32
vrednost: 8^2/(1*1) | 64
vrednost: 0.4^2/(0.2*0.2) | 4
kemija: H2 + I2 -> 2 HI
kemija: 2 NO2 -> N2O4
kemija: N2 + 3 H2 -> 2 NH3
molska: CaCO3 | 100
>>

:::simboli
K | equilibrium constant | K = \frac{[\mathrm{C}]^x \cdot [\mathrm{D}]^y}{[\mathrm{A}]^a \cdot [\mathrm{B}]^b} | – | no unit; constant at a given temperature
a, b | stoichiometric coefficients of the reactants | | – | exponents in the denominator of $K$
x, y | stoichiometric coefficients of the products | | – | exponents in the numerator of $K$
c | amount concentration of a substance | | mol/L | at equilibrium we write it with square brackets, $[\mathrm{HI}]$
k_1, k_2 | constants of proportionality for the rates of the two reactions | | | depend on temperature; $K = k_1/k_2$
Q | reaction quotient | | – | like $K$, but with the current concentrations
n | amount of gas | n = \frac{pV}{RT} | mol |
p | pressure of a gas | | kPa | at constant temperature proportional to the concentration of the gas: $p = cRT$
M | molar mass | | g/mol | mass of one mole of a substance
V | volume of a gas | | L | $1\,\mathrm{m^3} = 1000\,\mathrm{L}$
R | universal gas constant | | kPa \cdot L/(mol \cdot K) | $8.31\,\mathrm{kPa \cdot L/(mol \cdot K)}$
T | temperature | | K | in kelvins: $800\,^\circ\mathrm{C} = 1073\,\mathrm{K}$
:::
