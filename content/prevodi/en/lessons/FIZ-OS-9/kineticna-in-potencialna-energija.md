---
izvirnik: 364e1b9655a3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a technology lesson you are hammering nails into a bird box. The hammer has a mass of $0.5\,\text{kg}$. You can simply drop it onto the nail from a height of $30\,\text{cm}$. Or you can swing it so that it strikes at a speed of $5\,\frac{\text{m}}{\text{s}}$. Which blow drives the nail in deeper, and by what factor?

Your intuition says the swing. Physics can also tell you *how many times*. The hammer does work on the nail because it has **energy**: the ability to do work. We measure energy in the same units as work, in joules ($\mathrm{J}$). Once you can calculate it, you can predict how hard a hammer strikes, how fast a brick falls from scaffolding or from what height the weight of a pile driver must fall.

## Razlaga

**1. The old: work done in lifting.** You already know that when you lift something steadily, you overcome the weight $F_g = m g$ over the distance $h$. The work done is $A = m g h$ (we use $g = 10\,\frac{\text{N}}{\text{kg}}$). A bricklayer lifts a brick with a mass of $2\,\text{kg}$ onto scaffolding $3\,\text{m}$ high and does $60\,\text{J}$ of work.

**2. The new: potential energy.** Where did those $60\,\text{J}$ go? The brick “stores” them. If it falls off the scaffolding, it can smash something on the ground, so it can do work. The energy a body has because of its **height** is called **(gravitational) potential energy**:

$$W_p = m g h$$

The formula is the same as for the work done in lifting. The difference is in the meaning: work $A$ describes what is *happening* during the lift, while potential energy $W_p$ describes what the brick has once it is *lying* on the scaffolding. We measure the height $h$ from the **zero level**, which we choose ourselves, usually the ground or the lowest point of the motion. The brick on the scaffolding has $60\,\text{J}$ relative to the ground, but $0\,\text{J}$ relative to the scaffolding.

**3. Kinetic energy.** A hammer flying towards a nail can also do work, even though it is almost at ground level. It has energy because of its **motion**, **kinetic energy**:

$$W_k = \frac{m v^2}{2}$$

The speed $v$ is in $\frac{\text{m}}{\text{s}}$, the mass in $\text{kg}$ and the energy in $\text{J}$. Compare the two energies:

| | $W_p$ | $W_k$ |
|---|---|---|
| due to | height | motion |
| formula | $m g h$ | $\frac{m v^2}{2}$ |
| $h$ or $v$ $2\times$ | $2\times$ as much | $4\times$ as much |
| zero when | $h = 0$ | $v = 0$ |

The key difference is in the third row: in the formula the height appears to the first power, while the speed is **squared**. Potential energy is zero at the zero level, kinetic energy when the body is at rest.

:::premisli
The hammer at $5\,\frac{\text{m}}{\text{s}}$ has too little energy. How many times faster must you swing it for it to have four times as much kinetic energy: four times or less? Predict, then check by calculating.
---
Twice as fast, at $10\,\frac{\text{m}}{\text{s}}$, because $2^2 = 4$. At $5\,\frac{\text{m}}{\text{s}}$ it has $6.25\,\text{J}$, and at $10\,\frac{\text{m}}{\text{s}}$ it has $\frac{0.5 \cdot 100}{2} = 25\,\text{J}$.
:::

**4. The answer to the opening question.** At a height of $30\,\text{cm} = 0.3\,\text{m}$ the dropped hammer has a potential energy of $W_p = 0.5 \cdot 10 \cdot 0.3 = 1.5\,\text{J}$. The swung hammer has $W_k = \frac{0.5 \cdot 25}{2} = 6.25\,\text{J}$. The swing has about four times as much energy, so it drives the nail in deeper.

**5. Energy conversion.** When a hammer falls off the scaffolding, its height decreases and its speed increases: potential energy is converted into kinetic energy. If we neglect air resistance, their sum stays the same. A hammer with a mass of $0.5\,\text{kg}$ falls off scaffolding $20\,\text{m}$ high:

| Height | $W_p$ | $W_k$ | Sum |
|---|---|---|---|
| $20\,\text{m}$ | $100\,\text{J}$ | $0\,\text{J}$ | $100\,\text{J}$ |
| $10\,\text{m}$ | $50\,\text{J}$ | $50\,\text{J}$ | $100\,\text{J}$ |
| $0\,\text{m}$ | $0\,\text{J}$ | $100\,\text{J}$ | $100\,\text{J}$ |

The sum $W_k + W_p$ is called **mechanical energy**. The fact that it stays the same all the time is the **conservation of mechanical energy**. Energy does not disappear, it only changes form.

**6. The speed at the bottom.** If we release a body from rest at a height $h$, all of its potential energy is converted into kinetic energy:

$$m g h = \frac{m v^2}{2}$$

The mass is on both sides, so it cancels: $g h = \frac{v^2}{2}$, so $v^2 = 2 g h$ and $v = \sqrt{2 g h}$. For the hammer falling from $20\,\text{m}$ we get $v = \sqrt{400} = 20\,\frac{\text{m}}{\text{s}}$, which is $72\,\frac{\text{km}}{\text{h}}$. You would get the same speed from free fall ($v = g t$ after $t = 2\,\text{s}$), except that with energy you do not need the time.

:::premisli
A hammer with a mass of $0.5\,\text{kg}$ and a brick with a mass of $2\,\text{kg}$ fall off the scaffolding at the same time. The brick has four times as much potential energy. Does that mean it reaches the ground at a higher speed? Predict, then explain using energy.
---
No, both arrive at the same speed. The brick has four times as much potential energy, but it also has four times the mass that has to be set in motion. Both energies are proportional to the mass, so the mass cancels and $v = \sqrt{2 g h}$ is the same for both.
:::

**7. Friction.** When something slides over a rough surface, part of the mechanical energy is converted into **internal energy**: the surface and the body warm up. The sum $W_k + W_p$ therefore decreases, but the total energy is still conserved.

In the simulation below (“Kinetic and potential energy”), set the initial height to $5\,\text{m}$ and friction to “none”, and press “Release”. Watch the bars $E_p$, $E_k$ and “total” (the simulation labels energies with $E$, we use $W$): the height of the “total” bar does not change. Then increase the friction and watch how the bar $Q$, the internal energy, grows.

## Rešeni primeri

### Example 1: a brick on scaffolding

A brick with a mass of $2\,\text{kg}$ lies on scaffolding $3\,\text{m}$ above the ground. What is its potential energy relative to the ground? Take $g = 10\,\frac{\text{N}}{\text{kg}}$.

**Podatki:** $m = 2\,\text{kg}$, $h = 3\,\text{m}$ (the ground is the zero level), $g = 10\,\frac{\text{N}}{\text{kg}}$
**Iščemo:** the potential energy $W_p$

:::formula
$W_p = m g h$
:::

**Rešitev:**

1. The energy is due to height, so we use $W_p = m g h$.
2. Substitute: $W_p = 2 \cdot 10 \cdot 3 = 60\,\text{J}$.
3. Check the units: $\text{kg} \cdot \frac{\text{N}}{\text{kg}} \cdot \text{m} = \text{N} \cdot \text{m} = \text{J}$.
4. Answer: relative to the ground, the brick has $60\,\text{J}$ of potential energy, exactly as much as the work done in lifting it.

### Example 2: a cyclist

A cyclist with a mass (including the bicycle) of $80\,\text{kg}$ rides at a speed of $5\,\frac{\text{m}}{\text{s}}$. What is the cyclist's kinetic energy? What would it be at twice the speed?

**Podatki:** $m = 80\,\text{kg}$ (cyclist with bicycle), $v_1 = 5\,\frac{\text{m}}{\text{s}}$, $v_2 = 10\,\frac{\text{m}}{\text{s}}$
**Iščemo:** the kinetic energies $W_{k1}$ and $W_{k2}$

:::formula
$W_k = \dfrac{m v^2}{2}$
:::

**Rešitev:**

1. The energy is due to motion, so we use $W_k = \dfrac{m v^2}{2}$.
2. First we square only the speed, not the mass: $v_1^2 = 5^2 = 25$.
3. Substitute: $W_{k1} = \dfrac{80 \cdot 25}{2} = \dfrac{2000}{2} = 1000\,\text{J}$.
4. At $v_2$: $v_2^2 = 100$, so $W_{k2} = \dfrac{80 \cdot 100}{2} = 4000\,\text{J}$.
5. Answer: the cyclist has $1000\,\text{J}$ ($1\,\text{kJ}$) of kinetic energy, and at twice the speed $4000\,\text{J}$, which is four times as much.

### Example 3: a pile driver

On a building site, concrete piles are being driven into the ground. A crane lifts a weight with a mass of $400\,\text{kg}$ and drops it onto a pile. From what height above the pile must it be dropped to strike at a speed of $8\,\frac{\text{m}}{\text{s}}$? How much energy does it have on impact? Neglect friction and air resistance, $g = 10\,\frac{\text{N}}{\text{kg}}$.

**Podatki:** $m = 400\,\text{kg}$, $v = 8\,\frac{\text{m}}{\text{s}}$, initial speed $0$, $g = 10\,\frac{\text{N}}{\text{kg}}$, no friction or air resistance
**Iščemo:** the height $h$ and the kinetic energy $W_k$ on impact

:::formula
Conservation of energy: $m g h = \dfrac{m v^2}{2}$, so $h = \dfrac{W_k}{m g}$
:::

**Rešitev:**

1. **Energy on impact.** $W_k = \dfrac{400 \cdot 64}{2} = 12\,800\,\text{J}$.
2. **Energy at the top.** The weight is at rest there, so it has only potential energy. Since mechanical energy is conserved, $W_p = 12\,800\,\text{J}$.
3. **Height.** From $W_p = m g h$ we make $h$ the subject: $h = \dfrac{12\,800}{400 \cdot 10} = 3.2\,\text{m}$.
4. **Check** without the mass: $h = \dfrac{v^2}{2 g} = \dfrac{64}{20} = 3.2\,\text{m}$. The mass really does not matter for the height.
5. Answer: the crane must drop the weight from a height of $3.2\,\text{m}$ above the pile; on impact it has $12\,800\,\text{J}$ ($12.8\,\text{kJ}$) of energy.

### Example 4: your turn

A child with a mass of $30\,\text{kg}$ slides from rest down a slide $2\,\text{m}$ high. Neglect friction, $g = 10\,\frac{\text{N}}{\text{kg}}$. What is the child's speed at the bottom?

**Podatki:** $m = 30\,\text{kg}$, $h = 2\,\text{m}$, initial speed $0$, no friction, $g = 10\,\frac{\text{N}}{\text{kg}}$
**Iščemo:** the speed $v$ at the bottom

:::formula
$m g h = \dfrac{m v^2}{2}$, so $v = \sqrt{2 g h}$
:::

**Rešitev:**

1. At the top: $W_k = 0$, $W_p = 30 \cdot 10 \cdot 2 = 600\,\text{J}$.
2. At the bottom $W_p = 0$, so all the energy is kinetic: $W_k = 600\,\text{J}$.
3. From $W_k = \dfrac{m v^2}{2}$ calculate $v^2$, then $v$. Also check with $v = \sqrt{2 g h}$.

:::premisli
What is the child's speed at the bottom?
---
$v^2 = \dfrac{2 \cdot 600}{30} = 40$, so $v = \sqrt{40} \approx 6.3\,\frac{\text{m}}{\text{s}}$. We get the same from $\sqrt{2 \cdot 10 \cdot 2} = \sqrt{40}$.
:::

## Pogoste napake

- **The speed is not squared.** Anyone who calculates $\frac{m v}{2}$ gets $200\,\text{J}$ for the cyclist instead of $1000\,\text{J}$ and thinks that twice the speed means twice the energy. Only $v$ is squared, not $m \cdot v$; at twice the speed the energy is four times as large.
- **Mixing up the two formulas.** For $W_k$ we divide by $2$, for $W_p$ we do not. $W_p$ also includes $g$: anyone who takes just $m h$ is calculating with mass instead of weight and gets a result ten times too small.
- **Wrong units.** The mass must be in $\text{kg}$ (not in $\text{g}$), the height in $\text{m}$ (not in $\text{cm}$), the speed in $\frac{\text{m}}{\text{s}}$ (not in $\frac{\text{km}}{\text{h}}$). Convert first.
- **“A heavier body falls faster.”** It does have more energy, but also more mass. Without air resistance, all bodies falling from the same height arrive at the same speed $\sqrt{2 g h}$.
- **“With friction, energy disappears”** or the opposite, **“mechanical energy is always conserved”**. With friction, part of the mechanical energy is converted into internal energy. The mechanical energy decreases, the total stays the same.

## Povzetek

- Energy is the ability of a body to do work; we measure it in joules ($\mathrm{J}$).
- (Gravitational) potential energy is due to height: $W_p = m g h$; $h$ is measured from the chosen zero level. It equals the work done in lifting.
- Kinetic energy is due to motion: $W_k = \dfrac{m v^2}{2}$; at twice the speed it is four times as large.
- Without friction and air resistance, $W_p$ is converted into $W_k$ and back, and the sum $W_k + W_p$ stays the same.
- The speed of a body released from rest at a height $h$: $v = \sqrt{2 g h}$, independent of the mass.
- With friction, part of the mechanical energy is converted into internal energy.

## Drugače: Na sliki

Imagine energy as water in two glasses standing side by side: the left glass is $W_p$, the right one $W_k$.

- Hammer on the scaffolding: the left glass is full, the right one empty.
- During the fall, water flows from the left glass into the right one. If you look at both together, the amount of water is always the same.
- Just above the ground: the left one is empty, the right one full.

The water can also flow back: a ball that bounces gains height again. Friction is like a small hole in the tube between the glasses: some water drips out (internal energy). So there is less and less water in the glasses altogether. But on the floor below them there is exactly as much water as is missing from the glasses.

## Drugače: Iz vsakdanjega življenja

**A swing.** At its highest point it stops for an instant: there it has the most potential energy and no kinetic energy. At the bottom it is fastest and has the most kinetic energy. Without pushing off, each swing becomes slightly smaller because of air resistance and friction in the bearings.

**A car and its braking distance.** At $60\,\frac{\text{km}}{\text{h}}$ a car has four times as much kinetic energy as at $30\,\frac{\text{km}}{\text{h}}$. The brakes have to turn this energy into internal energy, so for the same braking the braking distance is about four times as long.

**A hydroelectric power station.** The water behind a dam has potential energy. When it flows down through the pipes, this is converted into kinetic energy; the water turns a turbine and the generator converts the energy into electrical energy.

## Drugače: Bolj natančno

Why is it exactly $\frac{m v^2}{2}$ in kinetic energy? From free fall you know that a body released from rest falls a distance $h = \frac{g t^2}{2}$ in a time $t$ and has a speed $v = g t$. The potential energy lost is

$$m g h = m g \cdot \frac{g t^2}{2} = \frac{m (g t)^2}{2} = \frac{m v^2}{2}.$$

So all the potential energy lost has appeared as $\frac{m v^2}{2}$. The unit agrees: $1\,\text{J} = 1\,\text{N} \cdot \text{m} = 1\,\frac{\text{kg} \cdot \text{m}^2}{\text{s}^2}$.

## Preveri se

? Which line correctly states what the energy of a body depends on?
- kinetic: mass and height; potential: mass and speed
~ You have swapped them. “Kinetic” means related to motion, so it depends on speed; potential energy depends on height.
+ kinetic: mass and speed; potential: mass, $g$ and height
- kinetic: speed only; potential: height only
~ Both also depend on mass: at the same speed or height, a heavier hammer does more work.
> $W_k = \dfrac{m v^2}{2}$ contains mass and speed, while $W_p = m g h$ contains mass, $g$ and height.

? A nail goes in deeper if you swing the hammer twice as fast. Why does the kinetic energy of the hammer become four times as large?
- It does not become four times as large, it only doubles.
~ That would be true if the speed in the formula were not squared.
+ Because the speed in the formula is squared: $2^2 = 4$.
- Because the mass of the hammer also increases at a higher speed.
~ The mass of the hammer is always the same; only the speed changes.
- Because in a faster swing the hammer also gains potential energy.
~ The height of the swing is not what matters; the difference is in the speed on impact.
> $W_k = \dfrac{m v^2}{2}$: if you double $v$, $v^2$ becomes four times as large, so $W_k$ also becomes four times as large.

? Estimate without calculating: which has more kinetic energy, a brick with a mass of $2\,\text{kg}$ at a speed of $4\,\frac{\text{m}}{\text{s}}$ or a hammer with a mass of $0.5\,\text{kg}$ at a speed of $8\,\frac{\text{m}}{\text{s}}$?
- The brick, because it is four times as heavy.
~ The mass is indeed four times as large, but the hammer's double speed makes $v^2$ four times as large.
- The hammer, because speed is more important than mass.
~ Speed is squared, but twice the speed gives only four times as much, the same as four times the mass.
+ Both have the same.
> The hammer has a quarter of the mass but four times the $v^2$. Both have $16\,\text{J}$: $\dfrac{2 \cdot 16}{2} = \dfrac{0.5 \cdot 64}{2}$.

? A stone with a mass of $1.5\,\text{kg}$ falls off a wall and has a kinetic energy of $90\,\text{J}$ just before it hits the ground. From what height did it fall? Neglect air resistance, $g = 10\,\frac{\text{N}}{\text{kg}}$.
- $60\,\text{m}$
~ This is $\dfrac{90}{1.5}$: you forgot $g$. Potential energy is $m g h$, not $m h$.
+ $6\,\text{m}$
- $3\,\text{m}$
~ You also divided by $2$, as for kinetic energy. There is no half in $W_p = m g h$.
> All the potential energy was converted into kinetic energy: $m g h = 90\,\text{J}$, so $h = \dfrac{90}{1.5 \cdot 10} = 6\,\text{m}$.

? A sack with a mass of $20\,\text{kg}$ slides down a builders' rubble chute from a height of $6\,\text{m}$. At the bottom its speed is $8\,\frac{\text{m}}{\text{s}}$. How much mechanical energy was converted into internal energy? ($g = 10\,\frac{\text{N}}{\text{kg}}$)
- $0\,\text{J}$, because mechanical energy is always conserved.
~ Mechanical energy is conserved only without friction. Without friction, the speed at the bottom would be about $11\,\frac{\text{m}}{\text{s}}$.
- $640\,\text{J}$
~ This is the kinetic energy at the bottom, not the difference between the energy at the top and at the bottom.
+ $560\,\text{J}$
- $1200\,\text{J}$
~ This is all the energy at the top. Part of it remained as kinetic energy, because the sack is still sliding at the bottom.
> At the top: $W_p = 20 \cdot 10 \cdot 6 = 1200\,\text{J}$. At the bottom: $W_k = \dfrac{20 \cdot 64}{2} = 640\,\text{J}$. Because of friction, the difference of $560\,\text{J}$ was converted into internal energy (the chute and the sack warm up).

:::simboli
W_k | kinetic energy | W_k = \dfrac{m v^2}{2} | J
W_p | (gravitational) potential energy | W_p = m g h | J | measured from the chosen zero level
A | work done in lifting | A = m g h | J | equal to $W_p$ at the final height
F_g | weight | F_g = m g | N
W_{k1}, W_{k2} | kinetic energy at the first and second speed | | J
m | mass | | kg
v | speed | | m/s | when falling from a height $h$: $v = \sqrt{2 g h}$
v_1, v_2 | first and second speed of the cyclist | | m/s
g | gravitational acceleration | | N/kg | approximately $10\,\mathrm{N/kg}$
h | height above the zero level | | m
t | time of fall | | s
:::
