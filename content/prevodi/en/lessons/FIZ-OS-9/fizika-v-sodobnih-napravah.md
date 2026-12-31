---
izvirnik: 32434c5caaca
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At a summer festival you open a map on your phone. A blue dot shows exactly which stage you are standing in front of. But the GPS satellites do not even know that you exist: your phone does not send them a single signal. So how does it know where it is?

You know the answer from every open-air concert. Anyone standing far from the stage hears the drum a little later than they see it being struck. From this delay you can calculate how far away the stage is, without sending the drummer anything.

At the same festival a **laser** reads music from a disc, a **solar cell** powers the loudspeaker by the tent, and part of the electricity for the sound system comes from a **nuclear power station**. With all four devices you are helped by knowledge you already have: distance, speed and time, electric power and work, magnets and coils.

## Razlaga

**1. First an example with sound.** You are standing on the grass in front of the stage. The drummer hits the cymbals, and you hear the sound $0.5\,\mathrm{s}$ later. The light reaches you practically instantly, while sound travels at a speed of about $340\,\mathrm{m/s}$. You get the distance from the relation for motion at a constant speed:

$$s = v \cdot t$$

$$s = 340 \cdot 0.5 = 170\,\mathrm{m}$$

The stage is $170\,\mathrm{m}$ away. Remember the key idea: **from the delay of a signal and its speed you calculate the distance**.

**2. The same idea in GPS.** More than twenty GPS satellites orbit the Earth, at a height of about $20\,000\,\mathrm{km}$. Each has an extremely accurate clock and constantly transmits a radio signal that says: “This is me, satellite number so-and-so, and my clock shows exactly this time.” The phone is only a **receiver**: it picks up the signal and compares the time it was sent with the time it was received. The difference is the delay $t$.

Radio waves do not travel at the speed of sound but at the **speed of light** $c = 300\,000\,\mathrm{km/s}$. So the relation is the same as with the drum, only with a different speed:

$$s = c \cdot t$$

One distance tells you only that you are somewhere on the surface of an imaginary sphere with the satellite at its centre. If the phone knows the distances to at least four satellites at once (they must not all lie in the same plane), it finds the only point that fits them all (the fourth satellite is needed because the clock in the phone is not as accurate as those on the satellites). That is where the blue dot is.

:::premisli
The clock on a satellite is slow by one millionth of a second ($0.000\,001\,\mathrm{s}$). Predict: by how much is the calculated distance wrong? And by how much would it be wrong if the signal travelled at the speed of sound?
---
At the speed of light, $300\,000\,000\,\mathrm{m/s}$, by $300\,\mathrm{m}$, which is the length of the whole festival site. With sound the error would be only about a third of a millimetre. This is because the signal is so fast that a tiny error in time means a large error in distance. That is why the satellites have such accurate clocks.
:::

**3. Laser: light of one colour in a narrow beam.** An ordinary bulb gives off a mixture of colours in all directions. A **laser** gives off light of **a single colour**, in a **narrow beam** that hardly spreads even over a long distance. Inside it, light travels back and forth between two mirrors and gets stronger as it does so. One of the mirrors lets a little light through, and that is where the beam comes out.

A narrow beam can be focused into a tiny spot. A CD player makes use of this. Along a spiral on the disc there are millions of tiny pits. Laser light is reflected strongly from the smooth part and weakly at the edge of a pit. A light sensor reads these changes as zeros and ones, and the electronics put the sound together from them. Unlike with a record player, no needle touches the disc.

The laser in a player is not powerful; its power is only a few thousandths of a watt. Even so, never look into a laser beam: the lens of the eye focuses the narrow beam into a tiny point on the retina, where all of the power is concentrated. The music you stream also travels part of the way as laser flashes along optical fibres.

**4. Solar cell: light frees electrons.** A solar cell is a thin slice of **silicon** with two differently treated layers. Light is made up of tiny packets of energy, **photons**. A photon that hits the cell gives its energy to one electron and frees it. The boundary between the layers always pushes the freed electrons in the same direction, so a voltage of about $0.5\,\mathrm{V}$ arises between the two sides of the cell. When we connect the cell in a circuit, current flows. The cell has no rotating parts and needs no fuel, but at night it gives no current.

Half a volt is too little for a loudspeaker. So we connect cells **in series**, like batteries, and the voltages add up. If $N$ is the number of cells and $U_1$ is the voltage of one cell:

$$U = N \cdot U_1$$

Twelve cells connected in series give:

$$U = 12 \cdot 0.5 = 6\,\mathrm{V}$$

You calculate the power of a panel as for any source: $P = U \cdot I$.

In the simulation below, “Light knocks out electrons (solar cell)”, set the wavelength to $700\,\mathrm{nm}$ (red light) and the light intensity to maximum. Then reduce the intensity almost to zero and move the wavelength towards $250\,\mathrm{nm}$ (violet and invisible ultraviolet light). Notice: intense red light does not knock out a single electron, but weak violet light does. **The colour decides whether an individual photon has enough energy. The intensity tells you how many photons arrive.** In the simulation, light knocks electrons out of a metal; in the silicon of a solar cell, even red photons can free them.

:::premisli
You move a solar-powered loudspeaker from the shade into the sun. Which changes more: the voltage of the cell or the current? Why?
---
Mainly the current. In the sun more photons fall on the cell every second, so more electrons are freed and a larger current flows. The voltage of one cell stays at about $0.5\,\mathrm{V}$, since it depends on the material of the cell, not on the amount of light.
:::

**5. Nuclear power station: heat from nuclei.** In Krško, Slovenia, there is a nuclear power station with an electric power of about $700\,\mathrm{MW}$. The fuel is **uranium**. When a **neutron**, a tiny particle from an atomic nucleus, hits a uranium nucleus, the nucleus splits into two smaller parts. This **fission** releases a lot of heat and also two or three new neutrons. These split further nuclei: a **chain reaction** arises. **Control rods** absorb neutrons. The deeper they are in the reactor, the fewer nuclei split.

The heat warms water and steam at high pressure is produced. The steam turns a **turbine**, and the turbine turns a **generator**. A generator works the opposite way to an electromagnet: in an electromagnet a current creates a magnetic field, while in a generator a rotating magnet next to coils drives a current. The cloud above the cooling tower is not smoke but tiny droplets of water, into which the water vapour condenses in the cold air.

Spent fuel contains **radioactive** substances: their nuclei decay by themselves and give off radiation. That is why they have to be stored safely for a long time; you can see how they decay in the simulation below, “Decay of nuclei (nuclear fuel and waste)”.

**6. Overview.**

| Device | What it makes use of | What you already know |
|---|---|---|
| GPS | the delay of a radio signal | $s = c \cdot t$ |
| laser | one colour, a narrow beam | reflection of light |
| solar cell | photons that free electrons | $U$, $I$, $P = U \cdot I$ |
| nuclear power station | heat from the fission of nuclei | magnet and coil |

## Rešeni primeri

### Example 1: a solar-powered loudspeaker

The panel on a portable loudspeaker gives a voltage of $6\,\mathrm{V}$ and a current of $0.5\,\mathrm{A}$. What is its power? Is it enough for a loudspeaker that uses $2.5\,\mathrm{W}$?

**Podatki:** $U = 6\,\mathrm{V}$, $I = 0.5\,\mathrm{A}$, the loudspeaker uses $2.5\,\mathrm{W}$
**Iščemo:** the power of the panel $P$

:::formula
$P = U \cdot I$
:::

**Rešitev:**

1. The units have no prefixes (V and A), so we just substitute: $P = 6\,\mathrm{V} \cdot 0.5\,\mathrm{A} = 3\,\mathrm{W}$.
2. Answer: the panel has a power of $3\,\mathrm{W}$, which is more than $2.5\,\mathrm{W}$, so in the sun it is enough for the loudspeaker.

### Example 2: the distance to a satellite

A phone finds that the signal from a GPS satellite travelled for $0.07\,\mathrm{s}$. How far away is the satellite?

**Podatki:** $t = 0.07\,\mathrm{s}$, $c = 300\,000\,\mathrm{km/s}$
**Iščemo:** the distance $s$

:::formula
$s = c \cdot t$
:::

**Rešitev:**

1. The signal is a radio wave, so we use the speed of light, not of sound.
2. The speed is in $\mathrm{km/s}$ and the time in $\mathrm{s}$, so the distance will be in $\mathrm{km}$: $s = 300\,000\,\mathrm{km/s} \cdot 0.07\,\mathrm{s} = 21\,000\,\mathrm{km}$.
3. It makes sense: the satellites are at a height of about $20\,000\,\mathrm{km}$, and this one is not directly above the phone but a little to the side, so it is slightly further away.
4. Answer: the satellite is about $21\,000\,\mathrm{km}$ away.

### Example 3: a solar-powered concert

The sound system at an open-air concert has a power of $2.4\,\mathrm{kW}$ and runs for $4$ hours. The organisers want to power it with solar panels, each with a power of $300\,\mathrm{W}$ in the sun. How many panels do they need? How much electrical work does the sound system use during the concert?

**Podatki:** $P = 2.4\,\mathrm{kW}$, $t = 4\,\mathrm{h}$, $P_1 = 300\,\mathrm{W}$
**Iščemo:** the number of panels $n$ and the work $A$

:::formula
$n = \dfrac{P}{P_1}$, then $A = P \cdot t$
:::

**Rešitev:**

1. The powers must be in the same unit: $2.4\,\mathrm{kW} = 2400\,\mathrm{W}$.
2. Each panel contributes $300\,\mathrm{W}$, so we divide: $n = \dfrac{2400\,\mathrm{W}}{300\,\mathrm{W}} = 8$.
3. We calculate the work in $\mathrm{kWh}$, because $\mathrm{kW}$ and hours are given: $A = 2.4\,\mathrm{kW} \cdot 4\,\mathrm{h} = 9.6\,\mathrm{kWh}$.
4. Answer: they need $8$ panels, and the sound system uses $9.6\,\mathrm{kWh}$ of electrical work.

### Example 4: your turn

A nuclear power station with an electric power of $700\,\mathrm{MW}$ runs for one hour. For how many concerts would this energy be enough, if the sound system of one concert has a power of $2\,\mathrm{kW}$ and runs for $5$ hours?

**Podatki:** $P_\mathrm{e} = 700\,\mathrm{MW}$, $t_\mathrm{e} = 1\,\mathrm{h}$, $P_\mathrm{k} = 2\,\mathrm{kW}$, $t_\mathrm{k} = 5\,\mathrm{h}$
**Iščemo:** the number of concerts $k$

:::formula
$A = P \cdot t$, then $k = \dfrac{A_\mathrm{e}}{A_\mathrm{k}}$
:::

**Rešitev:**

1. We write both powers in $\mathrm{kW}$: $700\,\mathrm{MW} = 700\,000\,\mathrm{kW}$.
2. The work of the power station in one hour: $A_\mathrm{e} = 700\,000\,\mathrm{kW} \cdot 1\,\mathrm{h} = 700\,000\,\mathrm{kWh}$.
3. Calculate the work of the sound system $A_\mathrm{k}$ yourself, and then the number of concerts $k$, then check:

:::premisli
What is $A_\mathrm{k}$, and what is $k$?
---
$A_\mathrm{k} = 2\,\mathrm{kW} \cdot 5\,\mathrm{h} = 10\,\mathrm{kWh}$. The number of concerts: $k = \dfrac{700\,000\,\mathrm{kWh}}{10\,\mathrm{kWh}} = 70\,000$. One hour of the power station is enough for $70\,000$ concerts.
:::

## Pogoste napake

- **“The satellite knows where I am.”** Faulty reasoning: the dot is in the right place, so the satellite must be watching me. In fact the satellite only transmits, and the phone does the calculating itself. Correction: GPS is like listening to a drum, not like making a call.
- **The speed of sound for a radio signal.** Radio waves are electromagnetic waves, like light. Correction: with GPS always use $c = 300\,000\,\mathrm{km/s}$, and take care to multiply the speed by the time, not divide.
- **“A laser is a very powerful torch.”** The laser in a player is weaker than a pocket torch. What is special is its light: of one colour and in a narrow beam. Correction: what sets a laser apart from a bulb is its single colour and narrow beam, not its power.
- **“A larger solar cell gives a larger voltage.”** The voltage of one cell depends on the material and is around $0.5\,\mathrm{V}$. A larger cell catches more photons and gives a larger current. Correction: for a larger voltage connect cells in series, $U = N \cdot U_1$.
- **“A reactor gives current like a battery.”** Uranium does not drive the current directly. Correction: the fission of nuclei gives heat, steam turns the turbine, and only the generator with its magnet and coils gives current.

## Povzetek

- GPS: the receiver measures the delay of radio signals from satellites and calculates the distances $s = c \cdot t$, $c = 300\,000\,\mathrm{km/s}$; it needs at least four satellites and very accurate clocks.
- A laser gives off light of one colour in a narrow beam; a CD player uses it to read the reflections from the pits on a disc.
- Silicon solar cell: photons free electrons, and one cell gives around $0.5\,\mathrm{V}$; connected in series: $U = N \cdot U_1$; power $P = U \cdot I$.
- The colour of the light decides whether a photon frees an electron, and the intensity decides how many electrons are freed.
- Nuclear power station: fission of uranium nuclei → heat → steam → turbine → generator → current; control rods absorb neutrons; the waste is radioactive.
- In calculations: $A = P \cdot t$, watch the units ($\mathrm{MW} \to \mathrm{kW}$, $\mathrm{kW}$ and $\mathrm{h}$ give $\mathrm{kWh}$).

## Drugače: Z analogijo

- **GPS is like counting until the thunder.** When lightning flashes, you count the seconds until the thunder and know how far away the storm is. The satellites are like “flashes” that tell you exactly when the signal set off.
- **A laser is like a choir singing the same note.** A crowd in a square makes noise: each person with a different voice, in their own direction. That is an ordinary bulb. A choir singing the same note in rhythm is a laser: one colour, all the waves marching together.
- **A solar cell is like a lift for electrons.** Each photon lifts one electron onto a higher shelf. From there the electron comes back down through the circuit and powers the loudspeaker on the way. More photons mean more lifted electrons, so a larger current. The height of the shelf, which is the voltage, stays the same.
- **A nuclear power station is like a pot with a pinwheel.** Under the pot, uranium “burns” instead of gas. Steam from the pot turns the pinwheel, and the pinwheel turns a magnet inside the coil of a bicycle dynamo.

## Drugače: Bolj natančno

**GPS.** Three distances would be enough for the position if the clock in the phone were perfect: only two points fit them, and one of those is far from the ground. But the clock in the phone is not perfect, so with the fourth satellite the phone also calculates how far off its own clock is. The clocks on the satellites are atomic clocks. At the height of the satellites time runs very slightly differently than on the ground (the theory of relativity explains this), so they are continually corrected.

**Laser.** The atoms in a laser are given energy (e.g. from an electric current). A photon passing an excited atom stimulates it to emit another photon that is exactly the same: of the same colour, in the same direction, in step. The mirrors make this process repeat, so the light gets stronger. A CD is read by invisible infrared light, and a Blu-ray disc by blue-violet light, which can be focused into a smaller spot.

**Photons.** The energy of a photon depends on colour: a violet photon has more energy than a red one, and an infrared one has even less. In silicon, electrons are freed even by photons with a wavelength of up to about $1100\,\mathrm{nm}$. A cell converts only around a fifth of the incoming light into electrical energy; the rest heats it up.

**Fission.** It is mainly uranium-235 that splits. The two fragments are new, radioactive nuclei. The number of undecayed nuclei falls by half in each **half-life**. For some waste this time is several thousand years.

## Preveri se

? A CD player reads music with a laser. How does laser light differ from the light of an ordinary bulb?
- The laser is very powerful, so it burns small holes into the disc when we play it.
~ The laser in a player is weak and does not change the disc during playback, it only reads reflections. A laser is not a “powerful torch”.
+ It has a single colour and a narrow beam that hardly spreads.
- It travels faster than the light of a bulb.
~ All light travels through air at practically the same speed, around $300\,000\,\mathrm{km/s}$.
> A laser gives off light of one colour in a narrow beam, so we can focus it into a tiny spot that can tell apart the pits on the disc.

? In what order do the steps in a nuclear power station follow each other?
- fission of nuclei → electric current → heat → steam
~ Uranium does not give current directly like a battery. The current is produced only in the generator, at the end of the chain.
+ fission of nuclei → heat → steam turns the turbine → the generator gives current
- steam turns the turbine → fission of nuclei → heat → the generator gives current
~ Steam is produced only from the heat released by fission. Without fission there is no steam.
- generator → turbine → steam → fission of nuclei
~ That is the wrong way round: the turbine turns the generator, not the other way round, and fission comes at the start.
> Fission releases heat, the heat turns water into steam, the steam turns the turbine, the turbine turns the generator, and in it a rotating magnet next to coils drives a current.

? What happens if we push the control rods deeper into the reactor?
- The reactor heats up more, because the rods hold in the heat.
~ The rods do not hold in heat, they absorb neutrons. Without neutrons there is less fission.
+ They absorb more neutrons, fewer nuclei split, less heat is released and the power station gives less power.
- Nothing, the rods only protect the workers from radiation.
~ The rods are in the reactor to regulate the chain reaction, not as a protective wall.
> Fewer free neutrons mean fewer fissions per second, and so less heat, steam and electric power.

? The signal from a GPS satellite travels for $0.08\,\mathrm{s}$. How far away is the satellite?
- $27.2\,\mathrm{m}$
~ That is the distance at the speed of sound ($340\,\mathrm{m/s}$). A radio signal travels at the speed of light.
- $3\,750\,000\,\mathrm{km}$
~ You get this if you divide the speed by the time. Distance is a product: $s = c \cdot t$.
+ $24\,000\,\mathrm{km}$
> $s = c \cdot t = 300\,000\,\mathrm{km/s} \cdot 0.08\,\mathrm{s} = 24\,000\,\mathrm{km}$.

? A loudspeaker needs a voltage of $9\,\mathrm{V}$. One solar cell gives $0.5\,\mathrm{V}$. How many cells do you have to connect in series?
- $4.5$
~ That is $9 \cdot 0.5$. You get the number of cells by dividing: how many half volts fit into $9\,\mathrm{V}$.
- one, if it is large enough
~ A larger cell gives a larger current, but the voltage of one cell stays around $0.5\,\mathrm{V}$.
+ $18$
> The voltages of cells connected in series add up: $N = \dfrac{9\,\mathrm{V}}{0.5\,\mathrm{V}} = 18$.

:::simboli
s | distance (path of the signal) | s = v \cdot t | m | in km for GPS
v | speed of sound | | m/s | about $340\,\mathrm{m/s}$
t | time (delay of the signal or running time) | | s | in hours for work
c | speed of light (radio waves) | | km/s | $300\,000\,\mathrm{km/s}$
U | voltage of the panel | U = N \cdot U_1 | V
N | number of cells connected in series | N = \dfrac{U}{U_1} | –
U_1 | voltage of one cell | | V | about $0.5\,\mathrm{V}$
P | power | P = U \cdot I | W | in kW for the concert
I | electric current | I = \dfrac{P}{U} | A
P_1 | power of one panel | | W
n | number of panels | n = \dfrac{P}{P_1} | –
A | electrical work | A = P \cdot t | kWh | or J
A_\mathrm{e} | work of the power station in one hour | A_\mathrm{e} = P_\mathrm{e} \cdot t_\mathrm{e} | kWh
A_\mathrm{k} | work of the sound system at one concert | A_\mathrm{k} = P_\mathrm{k} \cdot t_\mathrm{k} | kWh
P_\mathrm{e} | electric power of the power station | | MW
t_\mathrm{e} | running time of the power station | | h
P_\mathrm{k} | power of the concert sound system | | kW
t_\mathrm{k} | duration of the concert | | h
k | number of concerts | k = \dfrac{A_\mathrm{e}}{A_\mathrm{k}} | –
:::
