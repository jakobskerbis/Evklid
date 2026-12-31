---
izvirnik: 332e8c2346f7
stanje: preverjeno
demo: razpad
avtor: AI
---

## Zakaj se tega učimo

During the break Tilen explains: “A nuclear power plant is really just a big pressure cooker. The uranium in it burns like gas on a cooker, only hotter.”

Half of that is true: at the nuclear power plant in Krško, Slovenia, they really do heat water under high pressure. But uranium does not burn. When gas burns, the atoms merely rearrange into new molecules; in a reactor the nuclei themselves change. That is why a kilogram of uranium-235 gives a million times more energy than a kilogram of gas.

We will use numbers to show how much energy one reaction gives, which particle is missing in an equation, and how the Krško Nuclear Power Plant (NEK) keeps the chain reaction at the right power. All of this comes up in the Matura.

## Razlaga

**From decay to reaction.** In radioactive decay a nucleus decays by itself. In a **nuclear reaction by bombardment**, however, a particle (a neutron, a proton, an alpha particle) hits the nucleus and new nuclei are formed. The first such reaction was carried out by Rutherford in 1919, when he bombarded nitrogen with alpha particles:

$${}^{14}_{7}\mathrm{N} + {}^{4}_{2}\mathrm{He} \rightarrow {}^{17}_{8}\mathrm{O} + {}^{1}_{1}\mathrm{H}$$

Compare it with burning gas in the kitchen:

| | gas | nucleus |
|---|---|---|
| what changes | bonds | nuclei |
| what is conserved | atoms | $A$ and $Z$ |
| energy | eV | MeV |
| mass | the same | different |

**Conservation laws.** Four quantities are conserved in every nuclear reaction:

1. **number of nucleons**: the sum of the mass numbers $A$ (the upper indices) on the left is equal to the sum on the right;
2. **charge**: the sum of the atomic numbers $Z$ (the lower indices) on the left is equal to the sum on the right (an electron counts as $-1$);
3. **energy**, if we also count the rest energy $mc^2$;
4. **momentum**.

From the first two you find the unknown particle; you look it up in the periodic table by its atomic number $Z$. In Rutherford's reaction we have $Z = 8$ (oxygen) and $A = 17$ on the right, and also ${}^{1}_{1}\mathrm{H}$, a proton.

It is charge that is conserved, not the number of protons: in $\beta^-$ decay a neutron changes into a proton and an electron with charge $-1$.

**Mass is not conserved.** Dough weighs the same as its ingredients, but in a nucleus the total mass changes. The difference is the **mass defect of the reaction**:

$$\Delta m = m_\mathrm{before} - m_\mathrm{after}$$

From it we get the **reaction energy**:

$$W_\mathrm{r} = \Delta m \, c^2$$

If $\Delta m > 0$, the energy is released as the kinetic energy of the products or as a gamma photon. If $\Delta m < 0$, the incoming particle must bring enough kinetic energy. Rutherford's reaction has $\Delta m < 0$ (you will calculate it in Example 4), so it needs fast alpha particles.

**A quicker way with the unit u.** Atomic masses are given in tables in atomic mass units, $1\,\mathrm{u} = 1.66054\cdot10^{-27}\,\mathrm{kg}$. The rest energy of one unit is $1\,\mathrm{u}\cdot c^2 \approx 1.4924\cdot10^{-10}\,\mathrm{J}$ (with a more precise $c$), which is approximately $931.5\,\mathrm{MeV}$. So there is no need to convert into kilograms: you multiply $\Delta m$ in u by $931.5\,\mathrm{MeV/u}$.

Tables give the masses of **atoms**, not of bare nuclei. This does not matter if there are equal numbers of electrons on both sides. The $\beta^-$ decay of carbon-14 is like this:

$${}^{14}_{6}\mathrm{C} \rightarrow {}^{14}_{7}\mathrm{N} + {}^{0}_{-1}\mathrm{e} + \bar{\nu}$$

A carbon atom has 6 electrons, a nitrogen atom 7. On the right are the nitrogen nucleus, the six electrons that carbon had, and the emitted electron: together exactly a nitrogen atom. So you simply take the difference between the atomic masses and do not subtract the electron again:

$$\Delta m = 14.003242\,\mathrm{u} - 14.003074\,\mathrm{u}$$

$$\Delta m = 0.000168\,\mathrm{u}$$

This gives $0.156\,\mathrm{MeV}$. This energy is shared by the electron and the antineutrino $\bar{\nu}$, a particle with almost no mass and no charge. That is why electrons from $\beta^-$ decay have different energies.

In the simulation below (“Nuclear decay and half-life”) choose carbon-14: in one half-life half of the nuclei decay and each one releases $0.156\,\mathrm{MeV}$.

**Recoil in alpha decay.** Before the decay the nucleus is at rest. After the decay the alpha particle and the new nucleus have equal momenta in opposite directions, like a rifle and a bullet when a shot is fired. The kinetic energy is $W = p^2/(2m)$, so for the same $p$ the lighter particle gets more energy.

:::premisli
In the decay of radium the new nucleus is about 55 times heavier than the alpha particle. Estimate what fraction of the released energy the nucleus gets before you look at the answer.
---
The momenta are equal in size, and the kinetic energy is $p^2/(2m)$. For the same $p$ the particle with a mass 55 times smaller has a kinetic energy 55 times greater. The nucleus gets only about $2\,\%$ of the energy.
:::

**Chain reaction.** A slow neutron hits uranium-235 and the nucleus splits, for example:

$${}^{235}_{92}\mathrm{U} + {}^{1}_{0}\mathrm{n} \rightarrow {}^{141}_{56}\mathrm{Ba} + {}^{92}_{36}\mathrm{Kr} + 3\,{}^{1}_{0}\mathrm{n}$$

Fission produces 2 or 3 new neutrons. Each of them can split another nucleus. The number of fissions in one “generation” divided by the number in the previous one is the **multiplication factor**:

$$k = \frac{N_2}{N_1}$$

When $k < 1$ the reaction dies out, when $k = 1$ it runs steadily (reactor), when $k > 1$ the number of fissions grows rapidly (bomb). In a small piece of uranium many neutrons escape through the surface before they hit anything, so $k < 1$. The **critical mass** is the smallest mass at which $k = 1$.

**The reactor in Krško.** NEK has a pressurised water reactor with an electrical power of about $700\,\mathrm{MW}$ and a thermal power of about $2000\,\mathrm{MW}$. Diagram:

:::risba skica
opis: Diagram of a pressurised water power plant. On the left is the reactor vessel with water (3), inside it three vertical fuel rods (1), with two control rods (2) reaching in from above. The primary circuit carries hot water to the right into the steam generator (4) and returns it. From the steam generator the steam goes into the turbine (5), which turns the generator (6). The steam from the turbine goes down into the condenser (7), which is cooled by the river Sava; the water returns to the steam generator.
območje: 0; 0 .. 12; 7
enota: 24
pravokotnik: 0,4; 0,8 .. 3,4; 5 | modra
črta: 1,1; 1,3 -> 1,1; 3,6 | debelo
črta: 1,9; 1,3 -> 1,9; 3,6 | debelo
črta: 2,7; 1,3 -> 2,7; 3,6 | debelo
črta: 1,5; 6,2 -> 1,5; 3,0 | rdeča debelo
črta: 2,3; 6,2 -> 2,3; 3,0 | rdeča debelo
napis: 1,5; 1,05 | 1 | sredina
napis: 1,9; 6,5 | 2 | sredina
napis: 3,0; 4,4 | 3 | sredina
puščica: 3,4; 4,4 -> 5,0; 4,4
puščica: 5,0; 1,4 -> 3,4; 1,4
pravokotnik: 5,0; 0,8 .. 6,6; 5 | oranžna
napis: 5,8; 2,9 | 4 | sredina
puščica: 6,6; 4,4 -> 8,2; 4,4
lik: 8,2; 3,6 -> 9,8; 3,0 -> 9,8; 5,8 -> 8,2; 5,2 | zelena
napis: 9,0; 4,4 | 5 | sredina
črta: 9,8; 4,4 -> 10,5; 4,4
krog: 11,2; 4,4 | 0,7 | modra
napis: 11,2; 4,4 | 6 | sredina
puščica: 9,0; 3,3 -> 9,0; 2,2
pravokotnik: 8,2; 0,8 .. 9,8; 2,2 | siva
napis: 9,0; 1,5 | 7 | sredina
puščica: 8,2; 1,4 -> 6,6; 1,4
puščica: 11,8; 1,5 -> 9,8; 1,5 | Sava | nad
podnapis: 1 fuel, 2 control rods, 3 water, 4 steam generator, 5 turbine, 6 generator, 7 condenser
:::

1. The **fuel** consists of uranium oxide pellets in metal tubes, the fuel rods. The uranium is enriched: instead of $0.7\,\%$ uranium-235 it contains about $4\,\%$.
2. The **moderator** is water. Fast neutrons lose speed in collisions with hydrogen nuclei, and slow ones split uranium-235 much more easily.
3. The **control rods** made of silver, indium and cadmium **absorb** neutrons, they do not slow them down. Boric acid is also added to the water; boron-10 likewise absorbs neutrons. In this way they keep $k = 1$.
4. The **coolant** is the same water. In the primary circuit it is at about $300\,\mathrm{^\circ C}$ and a pressure of $155\,\mathrm{bar}$, so it does not boil.
5. **Steam circuit.** In the steam generator the primary water, through the walls of the tubes, turns the water of the secondary circuit into steam. The steam drives the turbine and generator, and in the condenser it is cooled by water from the Sava. The radioactive primary water never reaches the turbine.

Only about a third of the heat becomes electrical energy; the rest is carried away by the cooling water.

:::premisli
An operator pushes the control rods deeper into the core. What happens to the factor $k$ and to the power of the reactor?
---
The rods absorb more neutrons, so $k$ falls below $1$ and the number of fissions decreases with every generation. The power falls. When they are pushed all the way in, the chain reaction stops.
:::

## Rešeni primeri

### Example 1: boron in the control system

Boron-10 captures a neutron: ${}^{10}_{5}\mathrm{B} + {}^{1}_{0}\mathrm{n} \rightarrow {}^{7}_{3}\mathrm{Li} + \mathrm{X}$. Which particle is $\mathrm{X}$? How much energy is released? Calculate it in two ways.

**Podatki:** $M(\mathrm{B}) = 10.012937\,\mathrm{u}$; $m_\mathrm{n} = 1.008665\,\mathrm{u}$; $M(\mathrm{Li}) = 7.016003\,\mathrm{u}$; $M(\mathrm{He}) = 4.002603\,\mathrm{u}$; $1\,\mathrm{u} = 1.66054\cdot10^{-27}\,\mathrm{kg}$; $c = 3.00\cdot10^{8}\,\mathrm{m/s}$
**Iščemo:** the particle $\mathrm{X}$ and the reaction energy $W_\mathrm{r}$

:::formula
Conservation of $A$ and $Z$; $\Delta m = m_\mathrm{before} - m_\mathrm{after}$; $W_\mathrm{r} = \Delta m \cdot 931.5\,\mathrm{MeV/u}$ or $W_\mathrm{r} = \Delta m \, c^2$
:::

**Rešitev:**

1. Nucleons: $10 + 1 = 7 + A$, so $A = 4$.
2. Charge: $5 + 0 = 3 + Z$, so $Z = 2$. The element with $Z = 2$ is helium, $\mathrm{X} = {}^{4}_{2}\mathrm{He}$, an alpha particle.
3. We add up the masses on each side, before the reaction $M(\mathrm{B}) + m_\mathrm{n}$, after it $M(\mathrm{Li}) + M(\mathrm{He})$:

   $$m_\mathrm{before} = 11.021602\,\mathrm{u}$$

   $$m_\mathrm{after} = 11.018606\,\mathrm{u}$$

4. The mass before is greater, so energy is released:

   $$\Delta m = 0.002996\,\mathrm{u}$$

5. First way, with the unit u:

   $$W_\mathrm{r} = 0.002996 \cdot 931.5\,\mathrm{MeV}$$

   $$W_\mathrm{r} \approx 2.79\,\mathrm{MeV}$$

6. Second way: we multiply $\Delta m$ by $1.66054\cdot10^{-27}\,\mathrm{kg/u}$, then by $c^2$:

   $$\Delta m \approx 4.975\cdot10^{-30}\,\mathrm{kg}$$

   $$W_\mathrm{r} = \Delta m \, c^2 \approx 4.48\cdot10^{-13}\,\mathrm{J}$$

   This is $2.80\,\mathrm{MeV}$; the small difference is only due to the rounded $c$ and the rounded intermediate results.
7. Answer: the particle $\mathrm{X}$ is an alpha particle; about $2.8\,\mathrm{MeV}$ is released. The neutron disappears in the process, so boron damps the chain reaction well.

### Example 2: a smoke detector in the kitchen

The smoke detector above the cooker contains americium-241, which undergoes alpha decay into neptunium-237. What is the reaction energy? How much does the alpha particle get, and how much the recoiling nucleus?

**Podatki:** $M(\mathrm{Am}) = 241.056829\,\mathrm{u}$; $M(\mathrm{Np}) = 237.048173\,\mathrm{u}$; $M(\mathrm{He}) = 4.002603\,\mathrm{u}$; the americium nucleus is at rest before the decay
**Iščemo:** $W_\mathrm{r}$, the kinetic energy of the alpha particle $W_\alpha$ and of the nucleus $W_\mathrm{Np}$

:::formula
$W_\mathrm{r} = \Delta m \cdot 931.5\,\mathrm{MeV/u}$; conservation of momentum: $p_\alpha = p_\mathrm{Np}$, so $W_\alpha = W_\mathrm{r} \cdot \dfrac{m_\mathrm{Np}}{m_\mathrm{Np} + m_\alpha}$
:::

**Rešitev:**

1. Equation: ${}^{241}_{95}\mathrm{Am} \rightarrow {}^{237}_{93}\mathrm{Np} + {}^{4}_{2}\mathrm{He}$; $241 = 237 + 4$ and $95 = 93 + 2$.
2. There are 95 electrons on the left and $93 + 2$ on the right, so we may subtract atomic masses. The mass after the decay is $M(\mathrm{Np}) + M(\mathrm{He})$:

   $$m_\mathrm{after} = 241.050776\,\mathrm{u}$$

   $$\Delta m = 0.006053\,\mathrm{u}$$

3. Reaction energy:

   $$W_\mathrm{r} = 0.006053 \cdot 931.5\,\mathrm{MeV}$$

   $$W_\mathrm{r} \approx 5.64\,\mathrm{MeV}$$
4. The momenta are equal in size, so the energy is shared in inverse proportion to the masses. For the masses we simply use the mass numbers.
5. The share of the alpha particle is $237/241$, the share of the nucleus $4/241$:

   $$W_\alpha = 5.638\,\mathrm{MeV} \cdot \frac{237}{241}$$

   $$W_\alpha \approx 5.54\,\mathrm{MeV}$$

   $$W_\mathrm{Np} = 5.638\,\mathrm{MeV} \cdot \frac{4}{241}$$

   $$W_\mathrm{Np} \approx 0.094\,\mathrm{MeV}$$
6. Answer: $5.64\,\mathrm{MeV}$ is released; the alpha particle carries away $5.54\,\mathrm{MeV}$, the neptunium nucleus only $0.09\,\mathrm{MeV}$. (Most measured alpha particles have $5.49\,\mathrm{MeV}$, because the neptunium nucleus is left excited and gives off the difference as a gamma photon.)

### Example 3: how much uranium for a pot of pasta

The fission ${}^{235}_{92}\mathrm{U} + {}^{1}_{0}\mathrm{n} \rightarrow {}^{141}_{56}\mathrm{Ba} + {}^{92}_{36}\mathrm{Kr} + 3\,{}^{1}_{0}\mathrm{n}$ releases energy. How much uranium-235 would have to be split to heat $2\,\mathrm{L}$ of water for pasta from $20\,\mathrm{^\circ C}$ to boiling point? Assume that all the energy goes into the water.

**Podatki:** $M(\mathrm{U}) = 235.043930\,\mathrm{u}$; $m_\mathrm{n} = 1.008665\,\mathrm{u}$; $M(\mathrm{Ba}) = 140.914403\,\mathrm{u}$; $M(\mathrm{Kr}) = 91.926173\,\mathrm{u}$; $m_\mathrm{v} = 2\,\mathrm{kg}$; $c_\mathrm{v} = 4200\,\mathrm{J/(kg\,K)}$; $\Delta T = 80\,\mathrm{K}$; $1\,\mathrm{MeV} = 1.602\cdot10^{-13}\,\mathrm{J}$; $1\,\mathrm{u} = 1.66054\cdot10^{-27}\,\mathrm{kg}$
**Iščemo:** the mass of uranium-235 $m_\mathrm{U}$

:::formula
$W_\mathrm{r} = \Delta m \cdot 931.5\,\mathrm{MeV/u}$; $Q = m_\mathrm{v} c_\mathrm{v} \Delta T$; $N = \dfrac{Q}{W_\mathrm{r}}$; $m_\mathrm{U} = N \cdot m_1$
:::

**Rešitev:**

1. Before the fission there are uranium and a neutron. After it there are barium, krypton and **three** neutrons, which have $3 \cdot 1.008665 = 3.025995$ (in u).
2. The sum of the masses on each side and the difference:

   $$m_\mathrm{before} = 236.052595\,\mathrm{u}$$

   $$m_\mathrm{after} = 235.866571\,\mathrm{u}$$

   $$\Delta m = 0.186024\,\mathrm{u}$$

3. The energy of one fission in MeV, then in joules (times $1.602\cdot10^{-13}\,\mathrm{J/MeV}$):

   $$W_\mathrm{r} = 0.186024 \cdot 931.5\,\mathrm{MeV}$$

   $$W_\mathrm{r} \approx 173.3\,\mathrm{MeV}$$

   $$W_\mathrm{r} \approx 2.776\cdot10^{-11}\,\mathrm{J}$$

4. Heat for the water:

   $$Q = 2 \cdot 4200 \cdot 80\,\mathrm{J}$$

   $$Q = 672\,000\,\mathrm{J}$$

5. Number of fissions:

   $$N = \frac{672\,000\,\mathrm{J}}{2.776\cdot10^{-11}\,\mathrm{J}}$$

   $$N \approx 2.42\cdot10^{16}$$

6. One atom has $235.04\,\mathrm{u}$; in kilograms and then for all $N$ atoms ($m_\mathrm{U} = N \cdot m_1$):

   $$m_1 \approx 3.903\cdot10^{-25}\,\mathrm{kg}$$

   $$m_\mathrm{U} \approx 9.4\cdot10^{-9}\,\mathrm{kg}$$
7. Answer: about $9\,\mu\mathrm{g}$ of uranium-235 is enough. Of natural gas (about $50\,\mathrm{MJ/kg}$) we would burn about $13\,\mathrm{g}$, more than a million times more.

### Example 4: your turn

Calculate the reaction energy of Rutherford's reaction ${}^{14}_{7}\mathrm{N} + {}^{4}_{2}\mathrm{He} \rightarrow {}^{17}_{8}\mathrm{O} + \mathrm{X}$ and say what its sign means.

**Podatki:** $M(\mathrm{N}) = 14.003074\,\mathrm{u}$; $M(\mathrm{He}) = 4.002603\,\mathrm{u}$; $M(\mathrm{O}) = 16.999132\,\mathrm{u}$; $M(\mathrm{H}) = 1.007825\,\mathrm{u}$
**Iščemo:** the particle $\mathrm{X}$ and $W_\mathrm{r}$

:::formula
$\Delta m = m_\mathrm{before} - m_\mathrm{after}$; $W_\mathrm{r} = \Delta m \cdot 931.5\,\mathrm{MeV/u}$
:::

**Rešitev:**

1. $A$: $14 + 4 = 17 + 1$; $Z$: $7 + 2 = 8 + 1$. $\mathrm{X} = {}^{1}_{1}\mathrm{H}$, a proton.
2. Before the reaction there are nitrogen and helium, after it oxygen and hydrogen:

   $$m_\mathrm{before} = 18.005677\,\mathrm{u}$$

   $$m_\mathrm{after} = 18.006957\,\mathrm{u}$$
3. Calculate $\Delta m$ and $W_\mathrm{r}$ yourself, then check:

:::premisli
What is $W_\mathrm{r}$ and what does the sign tell us?
---
The mass after is greater:

$$\Delta m = -0.001280\,\mathrm{u}$$

Times $931.5\,\mathrm{MeV/u}$:

$$W_\mathrm{r} \approx -1.19\,\mathrm{MeV}$$

The products are heavier than the initial particles, so energy is not released but used up. The alpha particle must bring at least $1.19\,\mathrm{MeV}$ of kinetic energy (because of recoil, in reality slightly more).
:::

## Pogoste napake

- **Mass numbers instead of masses.** “$\Delta m = 241 - 237 - 4 = 0$, so nothing is released.” Mass numbers always match. The energy is hidden in small differences between the precise masses, so calculate with masses in u to six decimal places.
- **A forgotten particle.** In fission some people subtract only one neutron or forget the incoming one. Before calculating, write down all the particles and check $A$ and $Z$.
- **“Mass is conserved” or “the number of protons is conserved”.** What is conserved is the number of nucleons and the charge. The mass changes by $\Delta m$, and in $\beta^-$ decay a new proton is created.
- **You mix up the moderator and the control rods.** The moderator (water) slows neutrons down and thereby makes the reaction possible. The control rods and boron absorb neutrons and damp the reaction.
- **The electron counted twice in $\beta^-$ decay.** With atomic masses, $\Delta m = M(\text{parent}) - M(\text{daughter})$; the atomic mass of the daughter atom already includes the emitted electron, so do not subtract it again.

## Povzetek

- **Nuclear reaction by bombardment**: a particle hits a nucleus, new nuclei are formed.
- **What is conserved**: the number of nucleons ($A$), charge ($Z$), energy and momentum; you find the unknown particle from $A$ and $Z$ and the periodic table.
- **Reaction energy** from the difference in mass:
$$W_\mathrm{r} = \Delta m \, c^2$$
- $1\,\mathrm{u}$ corresponds to $931.5\,\mathrm{MeV}$; $\Delta m > 0$ releases energy, $\Delta m < 0$ uses it up.
- **Recoil in alpha decay**: the momenta are equal, the lighter alpha particle gets almost all the energy.
- **Multiplication factor** $k$: $k < 1$ dies out, $k = 1$ reactor, $k > 1$ avalanche; the critical mass gives $k = 1$.
- **Reactor**: fuel (enriched uranium), moderator (water slows neutrons down), control rods (absorb neutrons), coolant; NEK: pressurised primary circuit, steam generator, turbine, condenser with the Sava.

## Drugače: Na sliki

A chain reaction at two values of $k$:

:::risba skica
opis: Two fission chains. At the top, for k = 1, four nuclei in a row, each fission triggering exactly one more, shown by an arrow. At the bottom, for k = 2, one nucleus triggers two, these two trigger four, then 8, 16 and so on follow.
območje: 0; 0 .. 12; 7
enota: 24
napis: 0,2; 6,6 | k = 1 (reactor) | desno
krog: 1,5; 5,7 | 0,35 | modra polno
krog: 4,5; 5,7 | 0,35 | modra polno
krog: 7,5; 5,7 | 0,35 | modra polno
krog: 10,5; 5,7 | 0,35 | modra polno
puščica: 1,9; 5,7 -> 4,1; 5,7
puščica: 4,9; 5,7 -> 7,1; 5,7
puščica: 7,9; 5,7 -> 10,1; 5,7
napis: 0,2; 4,4 | k = 2 (avalanche) | desno
krog: 1,5; 2,3 | 0,35 | oranžna polno
krog: 4,5; 3,3 | 0,35 | oranžna polno
krog: 4,5; 1,3 | 0,35 | oranžna polno
krog: 7,5; 3,8 | 0,35 | oranžna polno
krog: 7,5; 2,8 | 0,35 | oranžna polno
krog: 7,5; 1,8 | 0,35 | oranžna polno
krog: 7,5; 0,8 | 0,35 | oranžna polno
puščica: 1,9; 2,4 -> 4,1; 3,2
puščica: 1,9; 2,2 -> 4,1; 1,4
puščica: 4,9; 3,4 -> 7,1; 3,8
puščica: 4,9; 3,2 -> 7,1; 2,8
puščica: 4,9; 1,4 -> 7,1; 1,8
puščica: 4,9; 1,2 -> 7,1; 0,9
napis: 10,2; 2,3 | 8, 16, … | sredina
:::

At the top each fission triggers exactly one new one: the power is constant. At the bottom the number of fissions doubles in every generation, and a generation lasts less than a thousandth of a second. The control rods and boron “cut off” the surplus arrows so that the upper picture is maintained.

## Drugače: Iz vsakdanjega življenja

- **A recipe and the conservation of $A$ and $Z$.** Two eggs do not turn into three. In a nucleus too the “ingredients” (nucleons and charge) are only rearranged, so you can find the missing particle from the equation.
- **Pressure cooker.** In it water does not boil at $100\,\mathrm{^\circ C}$. In the primary circuit of NEK the pressure is $155\,\mathrm{bar}$, so the water stays liquid at about $300\,\mathrm{^\circ C}$. Here Tilen was right, but not about uranium “burning”.

## Preveri se

? Which statement about a nuclear reaction is correct?
- The mass of the initial particles is always equal to the mass of the products.
~ This is true in the kitchen, not in the nucleus. The difference in mass is exactly the reaction energy divided by $c^2$.
- The number of protons on the left and right is always the same.
~ It is charge that is conserved, not the number of protons: in $\beta^-$ decay a new proton is created, but also an electron with charge $-1$.
+ The sum of the mass numbers and the sum of the atomic numbers are the same on the left and right.
- Every nuclear reaction releases energy.
~ If the products are heavier, $\Delta m < 0$ and the reaction uses up energy, like Rutherford's ($-1.19\,\mathrm{MeV}$).
> The number of nucleons and the charge are conserved (and also energy and momentum); the mass changes by $\Delta m$.

? Maja calculated the energy of the alpha decay of polonium-210: ${}^{210}_{84}\mathrm{Po} \rightarrow {}^{206}_{82}\mathrm{Pb} + {}^{4}_{2}\mathrm{He}$. **Step 1:** she checked $210 = 206 + 4$ and $84 = 82 + 2$. **Step 2:** $\Delta m = 210 - 206 - 4 = 0$. **Step 3:** she concluded that no energy is released in the decay. Where is the mistake?
- In step 1.
~ Step 1 is correct: this is how you check the conservation of nucleons and charge.
+ In step 2.
- In step 3.
~ The conclusion follows from step 2; it is wrong because $\Delta m$ is wrong, not because of the reasoning itself.
- Nowhere, polonium really does not release energy.
~ Polonium-210 is a strong alpha emitter; the energy comes from the difference between the precise masses, not the mass numbers.
> Because nucleons are conserved, mass numbers always match. You have to take the atomic masses in u: $\Delta m = 0.005806\,\mathrm{u}$, which gives $5.41\,\mathrm{MeV}$.

? Cobalt-60, which is also used to irradiate food, undergoes $\beta^-$ decay into nickel-60. The atomic masses are $M(\mathrm{Co}) = 59.933817\,\mathrm{u}$ and $M(\mathrm{Ni}) = 59.930786\,\mathrm{u}$. How much energy is released in one decay (in MeV)?
= 2.82 MeV | 0.02
~ 2.31 | You subtracted the electron twice: the atomic mass of nickel already includes the electron created in the decay.
~ 0.00303 | This is $\Delta m$ in u. Multiply it by $931.5\,\mathrm{MeV/u}$.
~ -2.82 | You subtracted in the wrong order: the mass before minus the mass after.
> $\Delta m = 59.933817 - 59.930786 = 0.003031\,\mathrm{u}$, $W_\mathrm{r} = 0.003031 \cdot 931.5\,\mathrm{MeV} \approx 2.82\,\mathrm{MeV}$.

? Compare a sphere of uranium-235 below the critical mass with a sphere above it. Why does the chain reaction die out in the smaller one?
- Because fission in the smaller sphere produces fewer neutrons.
~ Each fission gives 2 to 3 neutrons, regardless of the size of the piece.
+ Because the smaller sphere has more surface area relative to its volume, so more neutrons escape before they split another nucleus.
- Because the smaller sphere contains less moderator.
~ The moderator is not part of the piece of uranium; in pure uranium there is none in either sphere.
- Because the nuclei in the smaller sphere are more tightly bound.
~ The binding energy per nucleon is a property of the nucleus, not of the size of the piece.
> The smaller sphere has a larger surface-to-volume ratio, so $k < 1$. Above the critical mass few enough neutrons escape that $k \geq 1$.

? During the start-up of a reactor the number of neutrons in successive generations was measured (graph). The power has reached the desired value. What do the operators do?
:::risba stolpci
opis: Bar chart of the number of neutrons in four successive generations: 1000, 1050, 1103 and 1158.
stolpec: 1. | 1000
stolpec: 2. | 1050
stolpec: 3. | 1103
stolpec: 4. | 1158
os: number of neutrons
korak: 200
:::
- Nothing, because the number of neutrons hardly changes and the reaction is already steady.
~ The number grows by $5\,\%$ per generation; the generations follow one another in fractions of a second, so the power rises quickly.
- They pull out the control rods to slow the neutrons down.
~ Control rods absorb neutrons, they do not slow them down; pulling them out would increase $k$ even more.
+ They push the control rods in a little deeper so that $k$ falls from $1.05$ to $1$.
- They add more moderator to calm the reaction down.
~ The moderator slows neutrons down and thereby makes fission easier; it does not damp the reaction.
> $k = \dfrac{1050}{1000} = 1.05 > 1$, the power is rising. Deeper control rods absorb more neutrons until $k = 1$.

:::simboli
\Delta m | mass defect of the reaction | \Delta m = m_\mathrm{before} - m_\mathrm{after} | u | or kg; a positive value means energy is released
m_\mathrm{before} | total mass of the particles before the reaction | | u |
m_\mathrm{after} | total mass of the particles after the reaction | | u |
W_\mathrm{r} | reaction energy | W_\mathrm{r} = \Delta m \, c^2 | MeV | or J
c | speed of light | | m/s | $3.00\cdot10^{8}\,\mathrm{m/s}$
k | multiplication factor | k = \frac{N_2}{N_1} | – | reactor: $k = 1$
N_1 | number of fissions in one generation | | – |
A | mass number (number of nucleons) | | – |
Z | atomic number (charge of the nucleus in units of $e$) | | – |
\bar{\nu} | antineutrino | | – | almost no mass and no charge
N_2 | number of fissions in the next generation | | – |
p_\alpha | momentum of the alpha particle | | kg\,m/s |
p_\mathrm{Np} | momentum of the recoiling neptunium nucleus | | kg\,m/s |
W_\alpha | kinetic energy of the alpha particle | W_\alpha = W_\mathrm{r} \cdot \frac{m_\mathrm{Np}}{m_\mathrm{Np} + m_\alpha} | MeV |
m_\alpha | mass of the alpha particle | | u |
m_\mathrm{Np} | mass of the neptunium nucleus | | u |
W | kinetic energy | W = \frac{p^2}{2m} | J |
p | momentum | | kg\,m/s |
m | mass | | kg |
Q | heat for heating the water | Q = m_\mathrm{v} c_\mathrm{v} \Delta T | J |
m_\mathrm{v} | mass of the water | | kg |
c_\mathrm{v} | specific heat capacity of water | | J/(kg\,K) |
\Delta T | change in temperature | | K |
N | number of fissions | N = \frac{Q}{W_\mathrm{r}} | – |
m_\mathrm{U} | mass of the uranium-235 split | m_\mathrm{U} = N \cdot m_1 | kg |
m_1 | mass of one uranium-235 atom | | kg |
:::

<<RACUN
vrednost: 10.012937+1.008665-7.016003-4.002603 | 0.002996
vrednost: 0.002996*931.5 | 2.79
vrednost: 0.002996*1.66054e-27 | 4.975e-30
vrednost: 4.975e-30*(3.00e8)^2 | 4.48e-13
vrednost: 4.4775e-13/1.602e-13 | 2.795
vrednost: 241.056829-237.048173-4.002603 | 0.006053
vrednost: 0.006053*931.5 | 5.638
vrednost: 5.638*237/241 | 5.544
vrednost: 5.638*4/241 | 0.0936
vrednost: 235.043930+1.008665-140.914403-91.926173-3*1.008665 | 0.186024
vrednost: 0.186024*931.5 | 173.28
vrednost: 173.3*1.602e-13 | 2.776e-11
vrednost: 2*4200*80 | 672000
vrednost: 672000/(2.776*10^-11) | 2.421*10^16
vrednost: 235.04*1.66054*10^-27 | 3.903*10^-25
vrednost: 2.42*10^16*3.903*10^-25 | 9.445*10^-9
vrednost: 235.043930+1.008665 | 236.052595
vrednost: 140.914403+91.926173+3*1.008665 | 235.866571
vrednost: 672000/50e6 | 0.01344
vrednost: 14.003074+4.002603-16.999132-1.007825 | -0.00128
vrednost: -0.001280*931.5 | -1.192
vrednost: 14.003242-14.003074 | 0.000168
vrednost: 0.000168*931.5 | 0.1565
vrednost: 209.982874-205.974465-4.002603 | 0.005806
vrednost: 0.005806*931.5 | 5.408
vrednost: 59.933817-59.930786 | 0.003031
vrednost: 0.003031*931.5 | 2.823
vrednost: (0.003031-0.000549)*931.5 | 2.312
vrednost: 1050/1000 | 1.05
vrednost: 10.012937+1.008665 | 11.021602
vrednost: 7.016003+4.002603 | 11.018606
vrednost: 237.048173+4.002603 | 241.050776
vrednost: 241.056829-241.050776 | 0.006053
vrednost: 3*1.008665 | 3.025995
vrednost: 236.052595-235.866571 | 0.186024
vrednost: 14.003074+4.002603 | 18.005677
vrednost: 16.999132+1.007825 | 18.006957
vrednost: 18.005677-18.006957 | -0.00128
vrednost: 1.66053907e-27*299792458^2 | 1.4924e-10
>>
