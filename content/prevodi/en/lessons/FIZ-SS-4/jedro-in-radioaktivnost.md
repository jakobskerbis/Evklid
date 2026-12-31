---
izvirnik: 6c06ba65d6f7
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In 1896 Henri Becquerel was investigating whether uranium salts give off X-rays after being lit by the Sun. He wrapped photographic plates in black paper and placed uranium salt on them. Because it was cloudy for a few days, he put everything away in a drawer. When he developed the plates, they had darkened all the same, right under the uranium salt. So the uranium was radiating by itself, without light and without any kind of charging.

Where do this radiation and its energy come from? Marie and Pierre Curie discovered two more such elements, polonium and radium. Ernest Rutherford divided the radiation into types. His colleague Hans Geiger developed a counter that detects every single particle of radiation. Today a Geiger counter is connected to a loudspeaker: every detected particle is one click. Next to a piece of uranium ore the counter crackles like rain on a roof; in the classroom it clicks only rarely.

From this crackling we will work out what happens to the nucleus when it radiates, why the clicking near some substances dies away in a few days, and why the energy from nuclei is a million times greater than from burning.

## Razlaga

**1. What is in the nucleus.** At the centre of the atom is the nucleus, which is approximately $100\,000$ times smaller than the atom, yet contains almost all the mass. It is made up of **protons** (positive) and **neutrons** (no charge), together called **nucleons**. The number of protons is the **atomic number** $Z$; it determines the element. The number of all nucleons is the **mass number** $A$. We write the nucleus as ${}^{A}_{Z}\mathrm{X}$: the mass number $A$ at the top, the atomic number $Z$ at the bottom. Carbon-14 is ${}^{14}_{6}\mathrm{C}$: $6$ protons and $8$ neutrons.

We measure nuclei in **femtometres**: $1\,\mathrm{fm} = 10^{-15}\,\mathrm{m}$. The nucleons are packed together like marbles in a bag, so the volume of the nucleus is proportional to $A$, and the radius to the cube root of $A$:

$$r = r_0 \sqrt[3]{A}$$

Here $r_0 \approx 1.2\,\mathrm{fm}$. The nucleus of uranium-238 has a radius of about $1.2\,\mathrm{fm} \cdot \sqrt[3]{238} \approx 7.4\,\mathrm{fm}$. An atom measures about $10^{-10}\,\mathrm{m} = 100\,000\,\mathrm{fm}$.

Nuclei of the same element with different numbers of neutrons are **isotopes**. Carbon-12 and carbon-14 are isotopes of carbon. Protons repel each other electrically. The nucleus is nevertheless held together by the **strong nuclear force**, which attracts all nucleons but acts only over very short distances. Some combinations of protons and neutrons are stable, others are not. Sooner or later an unstable nucleus **decays**: it emits a particle and changes. Such a nucleus is **radioactive**.

**2. Three types of decay.** Rutherford distinguished the types of radiation by what stops them:

| Type | What flies out | What happens to the nucleus | What stops it |
|---|---|---|---|
| $\alpha$ | a helium nucleus ${}^{4}_{2}\mathrm{He}$ | mass number $-4$, $Z - 2$ | a sheet of paper, skin |
| $\beta^-$ | an electron | mass number unchanged, $Z + 1$ | a few mm of aluminium |
| $\gamma$ | a photon with an energy of about an MeV | mass and atomic numbers unchanged | thick lead, concrete |

In $\beta^-$ decay the electron does not come from the electron shells but is created in the nucleus: one neutron changes into a proton and an electron (and one more, almost undetectable, particle: an antineutrino). So the number of nucleons stays the same, but there is one more proton. The nucleus created by the decay is often excited. Just as an atom emits a photon when an electron jumps to a lower level, the nucleus emits a $\gamma$ photon. This has about a million times more energy than a photon of visible light.

When we write down a decay, the sum of the mass numbers and the sum of the atomic numbers (the charge) are conserved on both sides. Uranium-238 undergoes $\alpha$ decay:

$${}^{238}_{92}\mathrm{U} \rightarrow {}^{234}_{90}\mathrm{Th} + {}^{4}_{2}\mathrm{He}$$

Top: $238 = 234 + 4$. Bottom: $92 = 90 + 2$. Carbon-14 undergoes $\beta^-$ decay (we write the electron as ${}^{0}_{-1}\mathrm{e}$):

$${}^{14}_{6}\mathrm{C} \rightarrow {}^{14}_{7}\mathrm{N} + {}^{0}_{-1}\mathrm{e}$$

:::premisli
Radium-226 (${}^{226}_{88}\mathrm{Ra}$) undergoes $\alpha$ decay. Predict the mass number and atomic number of the new nucleus. Which gas is formed?
---
Mass number $226 - 4 = 222$, atomic number $88 - 2 = 86$. The element with $Z = 86$ is radon, ${}^{222}_{86}\mathrm{Rn}$. This gas seeps out of the ground and collects in cellars, because a little radium is decaying in rocks everywhere.
:::

**3. Half-life.** For an individual nucleus we cannot predict when it will decay; decay is random. But for an enormous number of nuclei a reliable rule applies: in every equal interval of time the same *fraction* of the nuclei decays. The time in which half of the nuclei decay is the **half-life** $t_{1/2}$. Iodine-131 has a half-life of $8$ days, carbon-14 $5730$ years, uranium-238 about $4.5$ billion years.

| Time elapsed | Fraction of undecayed nuclei |
|---|---|
| $0$ | $1$ |
| $t_{1/2}$ | $1/2$ |
| $2\,t_{1/2}$ | $1/4$ |
| $3\,t_{1/2}$ | $1/8$ |

On a graph this table is a curve that halves each time:

:::risba graf
opis: The fraction of undecayed nuclei in per cent as a function of time measured in half-lives. The curve starts at 100%; after one half-life it is at 50%, after two at 25%, after three at 12.5%. It never falls to zero.
x: 0 .. 4 | 1 | half-lives
y: 0 .. 100 | 25 | fraction of nuclei [%]
f: 100*2^(-x) | modra | 0 .. 4
točka: 1; 50 | 50 % | desno
točka: 2; 25 | 25 % | nad desno
točka: 3; 12,5 | 12,5 % | nad desno
:::

In the simulation below, choose iodine-131 and start the decay of $400$ nuclei. After three half-lives (at $24$ days) check how many nuclei are left. Repeat the experiment and notice that the number is not always exactly $50$, but it is always close.

:::premisli
A classmate says: “If half of the iodine decays in $8$ days, then the other half decays in $16$ days and nothing is left.” Another classmate objects: “The remaining nuclei are already old, so now they will decay faster.” What is wrong with each of these statements?
---
In the second $8$ days half of the *remaining* nuclei decay, not half of the initial ones. After $16$ days a quarter is left, after $24$ days an eighth. A nucleus does not “know” how long it has already existed, so the fraction that decays in the next $8$ days is always the same.
:::

We write the number of undecayed nuclei $N$ after a time $t$ in symbols:

$$N = N_0 \cdot 2^{-t/t_{1/2}}$$

$N_0$ is the initial number of nuclei. The **activity** $A$ is the number of decays per second; the unit is the becquerel, $1\,\mathrm{Bq} = 1\,\mathrm{s^{-1}}$. The activity is proportional to the number of nuclei, so it falls according to the same rule:

$$A = A_0 \cdot 2^{-t/t_{1/2}}$$

A Geiger counter detects only a fraction of the decays, but a constant fraction. So the number of clicks per minute also falls exactly as the activity does.

**Decay constant.** The Matura formula sheet also writes the decay law like this:

$$N = N_0 e^{-\lambda t}$$

$\lambda$ is the **decay constant** with the unit $\mathrm{s^{-1}}$. When it is small, it tells you approximately what fraction of the nuclei decays per second; the larger it is, the shorter the half-life:

$$\lambda = \frac{\ln 2}{t_{1/2}}$$

The two forms are the same: at $t = t_{1/2}$ we have $\lambda t = \ln 2$ and $e^{-\ln 2} = \tfrac12$. The activity is the number of nuclei multiplied by the fraction that decays per second:

$$A = \lambda N$$

With $A = \lambda N$ you can calculate from the activity how many nuclei there are in the sample.

**4. Nuclear energy.** When we weigh a nucleus precisely, its mass is *smaller* than the sum of the masses of the individual protons and neutrons. The difference is called the **mass defect** $\Delta m$. When the nucleons were bound into a nucleus, this mass was released as energy, described by Einstein's equation:

$$W_v = \Delta m \, c^2$$

$W_v$ is the **binding energy**: this is how much energy you would have to add to break the nucleus up into individual nucleons. If we divide it by the number of nucleons, we get the binding energy per nucleon. This tells us how tightly the nucleus is bound:

:::risba stolpci
opis: Binding energy per nucleon in MeV for five nuclei. Deuterium 1.1; helium-4 7.1; carbon-12 7.7; iron-56 8.8; uranium-235 7.6. It is highest for iron.
podnapis: Binding energy per nucleon
os: MeV per nucleon
korak: 2
stolpec: H-2 | 1,1
stolpec: He-4 | 7,1
stolpec: C-12 | 7,7
stolpec: Fe-56 | 8,8
stolpec: U-235 | 7,6
:::

The most tightly bound nuclei are the medium-heavy ones around iron. Energy is released when nuclei turn into more tightly bound ones, that is, towards the higher bars. There are two ways:

- **Fission**: a heavy nucleus, for example uranium-235, splits into two medium-heavy nuclei after being hit by a neutron. One fission releases about $200\,\mathrm{MeV}$. This is how the nuclear power plant in Krško, Slovenia, works.
- **Fusion**: light nuclei fuse into heavier ones, for example hydrogen into helium. This is how stars shine.

In burning, the reaction of one molecule releases only a few eV. In the fission of one nucleus it is about $200$ million eV, so a gram of uranium-235 gives approximately as much energy as a few tonnes of coal.

## Rešeni primeri

### Example 1: what is formed in the decay

Polonium-210 (${}^{210}_{84}\mathrm{Po}$) is an $\alpha$ emitter. Write the decay equation and find out which nucleus is formed. Lead has the atomic number $82$.

**Podatki:** nucleus ${}^{210}_{84}\mathrm{Po}$, $\alpha$ decay, lead $Z = 82$
**Iščemo:** the mass number and atomic number of the new nucleus, the name of the element

:::formula
In $\alpha$ decay ${}^{4}_{2}\mathrm{He}$ flies out: the mass number decreases by $4$, the atomic number by $2$.
:::

**Rešitev:**

1. Mass number: $210 - 4 = 206$, because the $\alpha$ particle carries away $4$ nucleons.
2. Atomic number: $84 - 2 = 82$, because it carries away $2$ protons.
3. Lead has $Z = 82$, so ${}^{206}_{82}\mathrm{Pb}$ is formed.
4. We check conservation: $210 = 206 + 4$ and $84 = 82 + 2$.
5. Answer: ${}^{210}_{84}\mathrm{Po} \rightarrow {}^{206}_{82}\mathrm{Pb} + {}^{4}_{2}\mathrm{He}$; lead-206 is formed.

### Example 2: clicking that slows down

Next to a sample of iodine-131 the Geiger counter gives $320$ clicks per minute in the loudspeaker (we have already subtracted the background). The half-life of iodine-131 is $8$ days. How many clicks per minute will we hear after $24$ days?

**Podatki:** $A_0 = 320$ clicks per minute, $t_{1/2} = 8\,\mathrm{days}$, $t = 24\,\mathrm{days}$
**Iščemo:** the click rate $A$ after $24$ days

:::formula
$A = A_0 \cdot 2^{-t/t_{1/2}}$
:::

**Rešitev:**

1. How many half-lives have passed: $\dfrac{t}{t_{1/2}} = \dfrac{24\,\mathrm{days}}{8\,\mathrm{days}} = 3$.
2. After three half-lives $2^{-3} = \dfrac{1}{8}$ of the activity is left, because it halves each time.
3. $A = \dfrac{320}{8} = 40$ clicks per minute.
4. Answer: we will hear $40$ clicks per minute, eight times fewer than at the start.

### Example 3: how old is the bone flute

Archaeologists dig up a flute made of bone. The carbon in living bone has a carbon-14 activity of approximately $16$ decays per minute per gram of carbon. In the flute they measure only $2$ decays per minute per gram. The half-life of carbon-14 is $5730$ years. How old is the flute?

**Podatki:** $A_0 = 16\,\mathrm{min^{-1}}$ per gram, $A = 2\,\mathrm{min^{-1}}$ per gram, $t_{1/2} = 5730\,\mathrm{years}$
**Iščemo:** the age $t$

:::formula
$A = A_0 \cdot 2^{-t/t_{1/2}}$, so $\dfrac{A_0}{A} = 2^{t/t_{1/2}}$
:::

**Rešitev:**

1. As long as the animal is alive, carbon-14 from its food constantly replaces what has decayed. The clock starts running at death.
2. By what factor the activity has decreased: $\dfrac{A_0}{A} = \dfrac{16}{2} = 8$.
3. $8 = 2^3$, so three half-lives have passed: $\dfrac{t}{t_{1/2}} = 3$.
4. $t = 3 \cdot 5730 = 17190$ years.
5. Answer: the flute is approximately $17\,000$ years old.

### Example 4: how many nuclei are in the sample

A hospital receives a sample of iodine-131 with an activity of $400\,\mathrm{MBq}$. The half-life of iodine-131 is $8.0$ days. How many iodine-131 nuclei are in the sample and how many are left after $12$ days?

**Podatki:** $A = 400\,\mathrm{MBq} = 4.00\cdot10^{8}\,\mathrm{Bq}$, $t_{1/2} = 8.0\,\mathrm{days}$, $t = 12\,\mathrm{days}$
**Iščemo:** $\lambda$, the number of nuclei $N_0$, and $N$ after $12$ days

:::formula
$\lambda = \dfrac{\ln 2}{t_{1/2}}$, $\quad A = \lambda N$, $\quad N = N_0 e^{-\lambda t}$
:::

**Rešitev:**

1. In seconds, because $1\,\mathrm{Bq} = 1\,\mathrm{s^{-1}}$: $t_{1/2} = 8.0 \cdot 86\,400\,\mathrm{s} \approx 6.91\cdot10^{5}\,\mathrm{s}$.
2. Decay constant: $\lambda = \dfrac{0.693}{6.91\cdot10^{5}\,\mathrm{s}} \approx 1.00\cdot10^{-6}\,\mathrm{s^{-1}}$.
3. $N_0 = \dfrac{A}{\lambda} = \dfrac{4.00\cdot10^{8}\,\mathrm{s^{-1}}}{1.00\cdot10^{-6}\,\mathrm{s^{-1}}} = 4.0\cdot10^{14}$.
4. The exponent after $12$ days: $\lambda t = 1.00\cdot10^{-6}\,\mathrm{s^{-1}} \cdot 1.04\cdot10^{6}\,\mathrm{s} = 1.04$, so $e^{-1.04} \approx 0.35$.
5. $N = 4.0\cdot10^{14} \cdot 0.35 = 1.4\cdot10^{14}$.
6. Check: $\dfrac{t}{t_{1/2}} = 1.5$ and $2^{-1.5} \approx 0.35$.
7. Answer: there are $4.0\cdot10^{14}$ nuclei in the sample; after $12$ days $1.4\cdot10^{14}$ of them are left.

### Example 5 – your turn: binding energy of helium

A proton has a mass of $1.00728\,\mathrm{u}$, a neutron $1.00866\,\mathrm{u}$ and a helium-4 nucleus $4.00151\,\mathrm{u}$. The atomic mass unit is $1\,\mathrm{u} = 1.661\cdot10^{-27}\,\mathrm{kg}$. Calculate the binding energy of the helium-4 nucleus in MeV.

**Podatki:** $m_p = 1.00728\,\mathrm{u}$; $m_n = 1.00866\,\mathrm{u}$; $m_\mathrm{He} = 4.00151\,\mathrm{u}$; $1\,\mathrm{u} = 1.661\cdot10^{-27}\,\mathrm{kg}$; $c = 3.00\cdot10^{8}\,\mathrm{m/s}$; $1\,\mathrm{eV} = 1.60\cdot10^{-19}\,\mathrm{J}$
**Iščemo:** the binding energy $W_v$ in MeV

:::formula
$\Delta m = 2m_p + 2m_n - m_\mathrm{He}$, then $W_v = \Delta m \, c^2$
:::

**Rešitev:**

1. Helium-4 has $2$ protons and $2$ neutrons: $2 \cdot 1.00728 + 2 \cdot 1.00866 = 4.03188$ (in units of u).
2. Mass defect: $4.03188 - 4.00151 = 0.03037$ (in units of u).
3. In kilograms: $\Delta m = 0.03037 \cdot 1.661\cdot10^{-27}\,\mathrm{kg} \approx 5.04\cdot10^{-29}\,\mathrm{kg}$.
4. Now calculate $W_v$ in joules yourself and convert it into MeV, then check:

:::premisli
What is $W_v$ and how much is that per nucleon?
---
$W_v = 5.04\cdot10^{-29}\,\mathrm{kg} \cdot (3.00\cdot10^{8}\,\mathrm{m/s})^2 \approx 4.54\cdot10^{-12}\,\mathrm{J}$. We divide by $1.60\cdot10^{-19}\,\mathrm{J/eV}$ and get $2.84\cdot10^{7}\,\mathrm{eV} \approx 28.4\,\mathrm{MeV}$. Per nucleon this is $28.4 / 4 = 7.1\,\mathrm{MeV}$, which matches the bar for He-4.
:::

## Pogoste napake

- **“After two half-lives there is nothing left.”** The student thinks that each half-life takes away half of the *initial* number. In fact half of the *remaining* nuclei decay, so what is left is $1/2$, $1/4$, $1/8$ and never exactly nothing. Each half-life divides by $2$, it does not subtract.
- **A fraction converted into the wrong number of half-lives.** A remaining quarter does not mean four half-lives but two, because $\tfrac14 = \left(\tfrac12\right)^2$. Ask yourself: how many times do I have to halve to get to this fraction?
- **An electron from the shells.** In $\beta^-$ decay the electron is created in the nucleus when a neutron changes into a proton. Anyone who thinks that an electron flies out of the shells does not understand why the atomic number increases by $1$ and a different element is formed.
- **Numbers mixed up in $\alpha$ decay.** The atomic number decreases by $2$, the mass number by $4$. The mistake “$Z - 4$” gives the wrong element. It helps to remember what an $\alpha$ particle is: ${}^{4}_{2}\mathrm{He}$, with $4$ at the top and $2$ at the bottom.
- **“Nuclear fuel burns like coal” or “mass is conserved”.** In a reactor there is no chemical burning with oxygen. The fission products are more tightly bound, so they have a slightly smaller total mass. This difference $\Delta m$ is released as the energy $\Delta m \, c^2$.

## Povzetek

- Nucleus: $Z$ protons, plus neutrons; notation ${}^{A}_{Z}\mathrm{X}$ with the mass number at the top and the atomic number at the bottom; isotopes have the same $Z$.
- $\alpha$ decay: ${}^{4}_{2}\mathrm{He}$ flies out, mass number $-4$, $Z - 2$. $\beta^-$ decay: neutron $\rightarrow$ proton + electron, $Z + 1$. $\gamma$ radiation: a photon, the nucleus stays the same element.
- When we write down a decay, the sum of the mass numbers and the sum of the atomic numbers are conserved.
- Half-life $t_{1/2}$: in this time half of the nuclei decay. $N = N_0 \cdot 2^{-t/t_{1/2}}$, and the same for the activity $A$ (unit Bq).
- Radius of the nucleus: $r = r_0 \sqrt[3]{A}$, $r_0 \approx 1.2\,\mathrm{fm}$.
- Decay constant: $N = N_0 e^{-\lambda t}$, $\lambda = \ln 2 / t_{1/2}$, activity $A = \lambda N$.
- Mass defect $\Delta m$ and binding energy $W_v = \Delta m \, c^2$; the nuclei around iron are the most tightly bound.
- Energy is released in the fission of heavy nuclei (power plant) and in the fusion of light ones (stars): millions of eV per nucleus, compared with only a few eV per molecule in a chemical reaction.

## Drugače: Z analogijo

Take $64$ coins and throw them on a table. Remove all those that landed tails up: these have “decayed”. Throw the remaining ones again and again remove the tails. After the first throw you have about $32$ coins left, after the second about $16$, after the third about $8$.

One throw is one half-life. For an individual coin you do not know when it will land tails up, but for all of them together you can predict very well how many are left. A coin does not remember how many throws it has already survived, so the probability is $1/2$ each time. In the same way a nucleus does not “know” how old it is.

The note of a piano string fades in a similar way: every second it loses approximately the same fraction of its loudness, so it never cuts off all at once.

## Drugače: Iz vsakdanjega življenja

- **Radon in the cellar.** Radon-222 is formed by the decay of radium in the ground and has a half-life of $3.8$ days. It builds up in poorly ventilated cellars, so ventilation reduces the radiation we breathe in.
- **Smoke detector.** It contains a little americium-241, an $\alpha$ emitter. The $\alpha$ particles ionise the air so that a weak current flows through it; smoke reduces the current and the detector beeps. The $\alpha$ particles are stopped by the casing itself.
- **Hospital.** Iodine-131 collects in the thyroid gland and irradiates it from the inside. Because of its half-life of $8$ days, it almost disappears from the body after a few weeks.
- **Krško power plant.** Heat from the fission of uranium-235 heats water, and the steam drives a turbine. For the same electricity a coal-fired power station would burn a mass of coal more than ten thousand times greater than the mass of uranium used by the nuclear one.

## Preveri se

? Three statements are true of $\alpha$ decay and one is not. Which one does **not** belong?
- A helium nucleus with two protons and two neutrons flies out.
~ This is true: an $\alpha$ particle is ${}^{4}_{2}\mathrm{He}$.
- The particles are stopped even by a sheet of paper.
~ This is true: $\alpha$ particles are heavy and charged, so they lose energy quickly.
+ The atomic number of the nucleus increases by $1$.
- The mass number of the nucleus decreases by $4$.
~ This is true: an $\alpha$ particle carries away four nucleons.
> The atomic number increases by $1$ in $\beta^-$ decay. In $\alpha$ decay it decreases by $2$.

? A Geiger counter next to a radon sample clicks $640$ times per minute. The half-life of radon-222 is $3.8$ days. How many times per minute does it click after $7.6$ days?
- $0$
~ You get this if you think that each half-life takes away half of the initial value. Half of the remaining nuclei decay.
- $320$
~ This is the situation after one half-life. Two have passed: $7.6 / 3.8 = 2$.
+ $160$
- $480$
~ $480 = 640 - 160$ is the part that has disappeared in this time (three quarters). The question is how much is left.
> $7.6\,\mathrm{days}$ is two half-lives: $640 \rightarrow 320 \rightarrow 160$ clicks per minute.

? Why does the atomic number of the nucleus increase by $1$ in $\beta^-$ decay?
- Because the atom loses one electron from its shells and becomes a positive ion.
~ The electron does not come from the shells, and an ion is not a different element. It is the nucleus that changes.
+ Because in the nucleus a neutron changes into a proton and an electron, and the electron flies out.
- Because the nucleus captures a proton from its surroundings.
~ In decay the nucleus does not take anything in, it emits. The proton is created in the nucleus itself.
- Because a photon flies out and carries away the negative charge.
~ A photon has no charge; that is $\gamma$ radiation, which does not change $Z$.
> In $\beta^-$ decay, neutron $\rightarrow$ proton + electron. There is one more proton, and the mass number stays the same.

? Ana is determining the age of some wood. (1) The activity of carbon-14 has fallen from $16$ to $4$ decays per minute per gram. (2) This is a quarter of the initial activity. (3) A quarter means four half-lives. (4) The age is $4 \cdot 5730 = 22920$ years. Which step is wrong?
- Step (1)
~ She copied the data correctly.
- Step (2)
~ $4/16 = 1/4$, this is indeed a quarter.
+ Step (3)
- Step (4)
~ The multiplication is correct, but with the wrong number of half-lives from the previous step.
> $\tfrac14 = \left(\tfrac12\right)^2$, so two half-lives have passed. The wood is $2 \cdot 5730 = 11460$ years old.

? When the fuel in a nuclear power plant is used up, everything that is formed has a slightly smaller mass than the fuel had before. Why?
- Because part of the uranium burns with oxygen and leaves as a gas.
~ In a reactor there is no chemical burning. The energy comes from the nuclei, not from the bonds between atoms.
- Because the mass stays the same; the energy is supplied by neutrons fed in from outside.
~ The neutrons only trigger the fission. The energy comes from the difference in mass before and after the fission.
+ Because the nuclei after fission are more tightly bound; the missing mass $\Delta m$ is released as the energy $\Delta m \, c^2$.
> Medium-heavy nuclei have a greater binding energy per nucleon than uranium. In the transition the energy $\Delta m \, c^2$ is released, about $200\,\mathrm{MeV}$ per fission.

? Iodine-131 has a half-life of $8$ days. A hospital receives a sample with an activity of $400\,\mathrm{MBq}$. What is its activity after $20$ days? (To the nearest tenth of an MBq.)
= 70.7 MBq | 0.2
~ 160 | You do not divide the activity by the number of half-lives. Each half-life halves it: $A = A_0 \cdot 2^{-t/t_{1/2}}$.
~ 100 | You must take all $2.5$ half-lives into account, not just the two whole ones.
~ 50 | $2.5$ half-lives have passed, not $3$.
> $\dfrac{t}{t_{1/2}} = \dfrac{20}{8} = 2.5$, $A = 400\,\mathrm{MBq} \cdot 2^{-2.5} \approx 70.7\,\mathrm{MBq}$.

? Thorium ${}^{232}_{90}\mathrm{Th}$ decays in a chain of $\alpha$ and $\beta^-$ decays until stable lead ${}^{208}_{82}\mathrm{Pb}$ is formed. How many $\beta^-$ decays are there in this chain?
= 4
~ 6 | This is the number of $\alpha$ decays: $\dfrac{232 - 208}{4} = 6$. Now use the atomic number to calculate the $\beta^-$ decays.
~ 8 | The difference between the atomic numbers is $8$, but six $\alpha$ decays reduce $Z$ by $12$. The $\beta^-$ decays increase it again.
> The mass number changes only in $\alpha$ decay: $\dfrac{232 - 208}{4} = 6$ $\alpha$ decays, which reduce $Z$ to $90 - 12 = 78$. To reach $82$ we need $4$ more, and each $\beta^-$ decay increases $Z$ by $1$: $4$ $\beta^-$ decays.

? What is the radius of the aluminium-27 nucleus? Take $r_0 = 1.2\,\mathrm{fm}$ and enter the result in femtometres.
= 3.6 fm | 0.05
~ 32.4 | You multiplied the mass number by $r_0$ without the root. The radius grows with the cube root of $A$: $r = r_0 \sqrt[3]{A}$.
~ 10.8 | You divided the mass number by $3$. You need the cube root: $\sqrt[3]{27} = 3$.
> $r = r_0 \sqrt[3]{A} = 1.2\,\mathrm{fm} \cdot \sqrt[3]{27} = 1.2\,\mathrm{fm} \cdot 3 = 3.6\,\mathrm{fm}$.

? A cubic metre of air in a cellar contains $2.0\cdot10^{7}$ nuclei of radon-222 with a half-life of $3.8$ days. What is the activity of the radon in this air? Enter the result in Bq.
= 42 Bq | 1
~ 61 | You forgot the $\ln 2$: $\lambda = \dfrac{\ln 2}{t_{1/2}}$, not $\dfrac{1}{t_{1/2}}$.
~ 3.6·10^6 | You left the half-life in days. A Bq is one decay per second, so convert days into seconds.
> $t_{1/2} = 3.8 \cdot 86\,400\,\mathrm{s} \approx 3.28\cdot10^{5}\,\mathrm{s}$, $\lambda = \dfrac{0.693}{3.28\cdot10^{5}\,\mathrm{s}} \approx 2.11\cdot10^{-6}\,\mathrm{s^{-1}}$, $A = \lambda N = 2.11\cdot10^{-6}\,\mathrm{s^{-1}} \cdot 2.0\cdot10^{7} \approx 42\,\mathrm{Bq}$.

:::simboli
N | number of undecayed nuclei | N = N_0 \cdot 2^{-t/t_{1/2}} | – |
N_0 | initial number of nuclei | | – |
Z | atomic number | | – | number of protons in the nucleus; determines the element
t | time elapsed | | s | can also be in days or years
t_{1/2} | half-life | | s | the time in which half of the nuclei decay
A | activity | A = A_0 \cdot 2^{-t/t_{1/2}} | Bq | in the notation ${}^{A}_{Z}\mathrm{X}$, however, the mass number
A_0 | initial activity | | Bq |
\alpha | alpha decay | | – | a ${}^{4}_{2}\mathrm{He}$ nucleus flies out
W_v | binding energy of the nucleus | W_v = \Delta m \, c^2 | J | often in MeV
\Delta m | mass defect | \Delta m = 2m_p + 2m_n - m_\mathrm{He} | kg | the relation is for helium-4
c | speed of light | | m/s | $3.00\cdot10^{8}\,\mathrm{m/s}$
m_p | mass of the proton | | u |
m_n | mass of the neutron | | u |
m_\mathrm{He} | mass of the helium-4 nucleus | | u |
r | radius of the nucleus | r = r_0 \sqrt[3]{A} | fm | here $A$ is the mass number
r_0 | constant for the radius of the nucleus | | fm | $r_0 \approx 1.2\,\mathrm{fm}$
e | Euler's number | | – | $e \approx 2.718$, the base of the natural logarithm
\lambda | decay constant | \lambda = \frac{\ln 2}{t_{1/2}} | s^{-1} | approximate fraction of the nuclei that decays per second (when $\lambda$ is small)
:::
