---
izvirnik: 04a7d931fad9
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In the school kitchen an old set of scales with a spring and a hook hangs from a peg. You hang a bag of potatoes on the hook, the spring stretches and the pointer shows the mass. Your classmate Jan is convinced: “If I hang two identical springs one below the other, the scales will be twice as stiff. After all, there is twice as much spring.”

Is he right? The answer is not obvious, but by the end of the lesson you will be able to calculate it. Springs are everywhere in a kitchen: in the scales, in the catch of a drawer, in the button of a toaster, in a clip for bags. Each works by the same simple rule. Once you know it, you can predict from a single measurement how a spring behaves under any other load, and you can put together a spring that is softer or stiffer than the one you have.

## Razlaga

**1. Let us measure.** We hang jars of spices with known weights on a spring. The **extension** $x$ is how much longer the spring becomes compared with its length when nothing hangs on it. It is not the total length of the spring.

| $F$ [N] | $x$ [cm] | $F/x$ [N/cm] |
|---|---|---|
| 1 | 1,25 | 0,8 |
| 2 | 2,5 | 0,8 |
| 3 | 3,75 | 0,8 |
| 4 | 5 | 0,8 |

Look at the second column. When the force doubles, the extension doubles too. For three times the force the extension is three times as large. The quotient in the third column is the same all the time.

:::premisli
On the same spring we hang a small pot with a weight of $6\,\mathrm{N}$. What will the extension be? Predict it from the table.
---
$7.5\,\mathrm{cm}$. Every newton stretches the spring by $1.25\,\mathrm{cm}$, so six newtons stretch it six times as much. We get the same result with $6\,\mathrm{N} : 0.8\,\mathrm{N/cm}$.
:::

**2. The rule.** The observation holds for every spring as long as we do not stretch it too much. We call it **Hooke's law**: the force with which we stretch a spring is directly proportional to the extension.

Why is that so? When the spring is stretched, the wire in each coil twists a little. As long as the twists are small, twice the force twists each coil twice as much, and all the coils contribute an equal share to the extension.

$$F = k\,x$$

The constant quotient $k$ is the **spring constant** (also called the stiffness of the spring). It tells you how many newtons are needed for each metre of extension. The unit is $\mathrm{N/m}$. Our spring has $k = 0.8\,\mathrm{N/cm} = 80\,\mathrm{N/m}$. The same holds when we compress a spring: $x$ is then the compression, the amount by which the spring gets shorter.

The $F(x)$ graph is therefore a straight line through the origin. The four points from the table lie exactly on it.
:::risba graf
opis: A graph of the force F in newtons (0 to 8) against the extension x in centimetres (0 to 10). Four measured points from the table: (1.25; 1), (2.5; 2), (3.75; 3) and (5; 4). The line F = kx passes through the origin. In the app k is changed with a slider; the selected value is k = {k} N/m. Two dashed lines show that a force of 4 N stretches the spring by {400/k:.1} cm.
x: 0 .. 10 | 1 | x (cm)
y: 0 .. 8 | 1 | F (N)
drsnik: k | 50 .. 200 | 10 | 80 | spring constant k in N/m
f: k*x/100 | modra
točka: 1,25; 1
točka: 2,5; 2
točka: 3,75; 3
točka: 5; 4
črta: 0; 4 -> 400/k; 4 -> 400/k; 0 | oranžna črtkano
napis: 400/k; 4,6 | {400/k:.1} cm | levo | oranžna
podnapis: F = kx for k = {k} N/m: a force of 4 N gives an extension of {400/k:.1} cm
:::

In the app, move the slider $k$. Notice two things: the line rotates but always stays fixed at the origin, and for a larger $k$ it is steeper. For a stiffer spring the same force of $4\,\mathrm{N}$ gives a smaller extension: at $k = 160\,\mathrm{N/m}$ only $2.5\,\mathrm{cm}$, at $80\,\mathrm{N/m}$ it is $5\,\mathrm{cm}$. The measured points lie on the line only at $k = 80\,\mathrm{N/m}$, because this is the constant of our spring.

In the simulation below (Hooke's law), pull the spring with an ever larger force and watch the extension. Notice that twice the force always gives twice the extension.

Kitchen springs are soft. A spring of a sports car's suspension is much stiffer; it has, for example, $70\,\mathrm{N/mm}$, which is $70\,000\,\mathrm{N/m}$. Ordinary production cars usually have softer springs. An adult with a weight of about $800\,\mathrm{N}$ would compress it by only approximately $1.1\,\mathrm{cm}$.

**3. The elastic limit.** A body is **elastic** if it returns to its original shape after the load is removed. A spring is elastic only up to a certain force. If you overload it, it stays permanently longer; during the overloading the force is no longer proportional to the extension, and predictions with the original length and $k$ no longer hold. We call this limit the **elastic limit**. More precisely, direct proportionality ends slightly earlier, at the limit of proportionality; for a spring the two limits almost coincide.

In the simulation below (Lab: Hooke's law and the elastic limit), hang weights one after another and read the extension. Watch at what load the points on the graph stop lying on the line, and what happens when you take the weights off.

**4. Two springs.** We can connect two springs in two ways:

- **In series**: one hangs below the other, with the load on the lower one. If the springs are light (their weight is negligible), both carry the **whole** weight of the load, so each stretches as if on its own. The total extension is the sum of the two: $x = x_1 + x_2$.
- **In parallel**: the springs hang side by side, with the load on a crossbar that connects them. Both stretch **equally**, while the weight is shared: $F = F_1 + F_2$. The stiffer spring carries more, so to keep the crossbar horizontal we hang the load closer to it.

:::risba skica
opis: Three arrangements of identical springs with k = 200 N/m and a load of 6 N, drawn to scale; one grid square is 1 cm. An unloaded spring is 5 cm long; dashed horizontal lines show where the end would be without the load. On the left a single spring: extension 3 cm. In the middle two springs in series, one below the other: each stretches by 3 cm, 6 cm in total. On the right two springs in parallel with a crossbar: each carries 3 N and stretches by 1.5 cm.
območje: 0; -21 .. 31; 1
enota: 9
mreža: da
črta: 0; 0 -> 31; 0 | debelo
črta: 4; 0 -> 4; -0,6 -> 4,8; -1,17 -> 3,2; -2,3 -> 4,8; -3,43 -> 3,2; -4,57 -> 4,8; -5,7 -> 3,2; -6,83 -> 4; -7,4 -> 4; -8
pravokotnik: 2,5; -8 .. 5,5; -10 | ozadje
napis: 4; -9 | 6 N | sredina
črta: 1; -5 -> 7; -5 | siva črtkano
puščica: 6,5; -5 -> 6,5; -8 | 3 cm | desno | oranžna
črta: 13; 0 -> 13; -0,6 -> 13,8; -1,17 -> 12,2; -2,3 -> 13,8; -3,43 -> 12,2; -4,57 -> 13,8; -5,7 -> 12,2; -6,83 -> 13; -7,4 -> 13; -8
črta: 13; -8 -> 13; -8,6 -> 13,8; -9,17 -> 12,2; -10,3 -> 13,8; -11,43 -> 12,2; -12,57 -> 13,8; -13,7 -> 12,2; -14,83 -> 13; -15,4 -> 13; -16
pravokotnik: 11,5; -16 .. 14,5; -18 | ozadje
napis: 13; -17 | 6 N | sredina
črta: 10; -10 -> 16; -10 | siva črtkano
puščica: 15,5; -10 -> 15,5; -16 | 6 cm | desno | oranžna
črta: 22; 0 -> 22; -0,6 -> 22,8; -1,04 -> 21,2; -1,92 -> 22,8; -2,81 -> 21,2; -3,69 -> 22,8; -4,57 -> 21,2; -5,46 -> 22; -5,9 -> 22; -6,5
črta: 26; 0 -> 26; -0,6 -> 26,8; -1,04 -> 25,2; -1,92 -> 26,8; -2,81 -> 25,2; -3,69 -> 26,8; -4,57 -> 25,2; -5,46 -> 26; -5,9 -> 26; -6,5
črta: 21; -6,5 -> 27; -6,5 | debelo
pravokotnik: 22,5; -6,5 .. 25,5; -8,5 | ozadje
napis: 24; -7,5 | 6 N | sredina
črta: 20,5; -5 -> 28; -5 | siva črtkano
puščica: 20; -5 -> 20; -6,5 | 1.5 cm | levo | oranžna
napis: 4; -20 | single | sredina
napis: 13; -20 | in series | sredina
napis: 24; -20 | in parallel | sredina
:::

The picture is to scale: one grid square is $1\,\mathrm{cm}$. All the springs are identical ($k = 200\,\mathrm{N/m}$, $5\,\mathrm{cm}$ long without a load), and all three arrangements carry the same load of $6\,\mathrm{N}$. The series arrangement stretches by $6\,\mathrm{cm}$, twice as much as a single spring. The parallel one by only $1.5\,\mathrm{cm}$, half as much.

From these two observations we get the constant of the combined spring. For a parallel connection $F = k_1 x + k_2 x$, so the constants add up:

$$k_\mathrm{v} = k_1 + k_2$$

For a series connection $x = \dfrac{F}{k_1} + \dfrac{F}{k_2}$ and at the same time $x = \dfrac{F}{k_\mathrm{z}}$. When we divide both sides by $F$, the reciprocals add up:

$$\frac{1}{k_\mathrm{z}} = \frac{1}{k_1} + \frac{1}{k_2}$$

For three or more springs in series, one more term is added for each spring. For two springs we can also write this as $k_\mathrm{z} = \dfrac{k_1 k_2}{k_1 + k_2}$.

:::premisli
Let us go back to Jan. You hang two identical springs with constant $k$ one below the other. Is the combined spring stiffer or softer than a single one, and why?
---
Softer, with a constant of $\dfrac{k}{2}$. Each spring carries the whole load and stretches as much as it would alone, so the total extension is doubled. The same force, twice the extension: the constant is halved. Jan would be right for a parallel connection.
:::

The same reasoning works in the opposite direction too. Imagine a spring as two halves connected in series: each carries the whole force and gives half the extension. So if you cut a spring in half, one half has half the extension for the same force and a constant of $2k$.

The graph shows how the two combinations behave for different springs. The initial springs have $k_1 = 400\,\mathrm{N/m}$ and $k_2 = 600\,\mathrm{N/m}$.

:::risba graf
opis: A graph of the force F in newtons (0 to 20) against the extension x in centimetres (0 to 14) for four lines through the origin: spring 1 (grey, labelled k₁), spring 2 (grey dashed, labelled k₂), the series connection (orange dashed) and the parallel connection (thick). In the app k₁ and k₂ are changed with sliders; the selected values are k₁ = {a} N/m and k₂ = {b} N/m, in series {a*b/(a+b):.0} N/m, in parallel {a+b} N/m. A horizontal line at 12 N crosses the lines at the extensions: parallel {1200/(a+b):.1} cm, spring 1 {1200/a:.1} cm, spring 2 {1200/b:.1} cm, series {1200*(a+b)/(a*b):.1} cm.
x: 0 .. 14 | 2 | x (cm)
y: 0 .. 20 | 4 | F (N)
drsnik: a | 200 .. 900 | 50 | 400 | constant of the first spring k₁ in N/m
drsnik: b | 200 .. 900 | 50 | 600 | constant of the second spring k₂ in N/m
f: a*x/100 | siva
f: b*x/100 | siva črtkano
f: a*b/(a+b)*x/100 | oranžna črtkano
f: (a+b)*x/100 | modra debelo
črta: 0; 12 -> 14; 12 | siva črtkano
napis: 1800/a; 18 | k_1 | desno
napis: 1400/b; 14 | k_2 | desno
napis: 1900/(a+b); 19 | k_v | levo | modra
točka: 1200/(a+b); 12 | | | modra
točka: 1200/b; 12
točka: 1200/a; 12
točka: 1200*(a+b)/(a*b); 12 | k_z | pod | oranžna
podnapis: k₁ = {a} N/m, k₂ = {b} N/m: in series {a*b/(a+b):.0} N/m, in parallel {a+b} N/m
:::

In print you see the initial state: at $12\,\mathrm{N}$ the parallel combination ($1000\,\mathrm{N/m}$) stretches by $1.2\,\mathrm{cm}$, the series one ($240\,\mathrm{N/m}$) by $5\,\mathrm{cm}$. In the app, first set $k_1 = k_2$: the series line is exactly half as steep as that of a single spring, the parallel one twice as steep. Then leave $k_1 = 400\,\mathrm{N/m}$ and increase $k_2$ up to $900\,\mathrm{N/m}$. Notice that the series line stays below the line of the softer spring: a series combination is always softer than the softest spring, a parallel one always stiffer than the stiffest.

In the simulation below (Springs in series and in parallel), hang the same weight first on one spring, then on two in series and on two in parallel. Compare the extensions.

## Rešeni primeri

### Example 1: how much do the onions weigh

The spring of a kitchen scale has a spring constant of $400\,\mathrm{N/m}$. When you hang a net of onions on the hook, the spring stretches by $3\,\mathrm{cm}$. With what force do the onions pull the spring?

**Podatki:** $k = 400\,\mathrm{N/m}$, $x = 3\,\mathrm{cm}$
**Iščemo:** the force $F$

:::formula
Hooke's law: $F = k\,x$
:::

**Rešitev:**

1. We convert the extension into metres, because $k$ is given in $\mathrm{N/m}$: $x = 3\,\mathrm{cm} = 0.03\,\mathrm{m}$.
2. We put in the numbers: $F = 400\,\mathrm{N/m} \cdot 0.03\,\mathrm{m} = 12\,\mathrm{N}$.
3. Answer: the onions pull the spring with a force of $12\,\mathrm{N}$, which corresponds to a mass of approximately $1.2\,\mathrm{kg}$.

### Example 2: the spring of a sports car

A sports car with a mass of $1200\,\mathrm{kg}$ stands on four identical springs, and its weight is shared between them approximately equally. Under the weight of the car each spring is compressed by $4.2\,\mathrm{cm}$. What is the spring constant of one spring? Compare it with the value $70\,\mathrm{N/mm}$ from the explanation.

**Podatki:** $m = 1200\,\mathrm{kg}$, four springs, $x = 4.2\,\mathrm{cm}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the spring constant $k$ of one spring

:::formula
The weight of the car $F_\mathrm{g} = m\,g$, on one spring $F = \dfrac{F_\mathrm{g}}{4}$; then $k = \dfrac{F}{x}$
:::

**Rešitev:**

1. The car is at rest, so the springs together hold up its weight: $F_\mathrm{g} = 1200\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2} = 11\,772\,\mathrm{N}$.
2. Each spring carries a quarter: $F = \dfrac{11\,772\,\mathrm{N}}{4} = 2943\,\mathrm{N}$.
3. The compression in metres: $x = 0.042\,\mathrm{m}$. Hooke's law holds for compression too.
4. $k = \dfrac{2943\,\mathrm{N}}{0.042\,\mathrm{m}} \approx 70\,071\,\mathrm{N/m}$.
5. Answer: the constant of one spring is approximately $70\,000\,\mathrm{N/m} = 70\,\mathrm{N/mm}$ (to two significant figures, as the compression is given). It agrees with the value from the explanation.

The calculation is simplified: the springs do not carry the wheels and axles, they are often tilted, and the weight is not shared completely equally. So the result agrees with the real value only approximately.

### Example 3: a basket on two springs

You hang a fruit basket with a weight of $24\,\mathrm{N}$ on two springs connected in series. The upper one has a constant of $300\,\mathrm{N/m}$, the lower one $600\,\mathrm{N/m}$. By how much does each spring stretch, and by how much does the basket go down? Check the result with the formula for a series connection. Then the reverse: what lower spring would you need instead of the one with $600\,\mathrm{N/m}$ for the combination to have a constant of $150\,\mathrm{N/m}$?

**Podatki:** $F = 24\,\mathrm{N}$, $k_1 = 300\,\mathrm{N/m}$, $k_2 = 600\,\mathrm{N/m}$, series connection, for the reverse $k_\mathrm{z}' = 150\,\mathrm{N/m}$
**Iščemo:** the extensions $x_1$, $x_2$, the total extension $x$ and the new lower spring $k_2'$

:::formula
Each spring carries the whole weight: $x_1 = \dfrac{F}{k_1}$, $x_2 = \dfrac{F}{k_2}$, $x = x_1 + x_2$; check with $k_\mathrm{z} = \dfrac{k_1 k_2}{k_1 + k_2}$; for the reverse $\dfrac{1}{k_2'} = \dfrac{1}{k_\mathrm{z}'} - \dfrac{1}{k_1}$
:::

**Rešitev:**

1. The upper spring holds the basket and the lower spring. The lower spring is very light, so the upper one is also pulled by $24\,\mathrm{N}$: $x_1 = \dfrac{24\,\mathrm{N}}{300\,\mathrm{N/m}} = 0.08\,\mathrm{m}$.
2. The lower spring: $x_2 = \dfrac{24\,\mathrm{N}}{600\,\mathrm{N/m}} = 0.04\,\mathrm{m}$. The stiffer spring stretches less.
3. In total: $x = 0.08\,\mathrm{m} + 0.04\,\mathrm{m} = 0.12\,\mathrm{m}$.
4. Check: $k_\mathrm{z} = \dfrac{300 \cdot 600}{300 + 600} = 200$, so $200\,\mathrm{N/m}$, and $\dfrac{24\,\mathrm{N}}{200\,\mathrm{N/m}} = 0.12\,\mathrm{m}$. It agrees.
5. The reverse: from $\dfrac{1}{k_\mathrm{z}'} = \dfrac{1}{k_1} + \dfrac{1}{k_2'}$ we get $\dfrac{1}{k_2'} = \dfrac{1}{150} - \dfrac{1}{300} = \dfrac{1}{300}$, so $k_2' = 300\,\mathrm{N/m}$. A softer combination needs a softer lower spring.
6. Answer: the upper spring stretches by $8\,\mathrm{cm}$, the lower one by $4\,\mathrm{cm}$, and the basket goes down by $12\,\mathrm{cm}$. The combined spring is softer than either of them alone. For $150\,\mathrm{N/m}$ you need a lower spring with $300\,\mathrm{N/m}$, the same as the upper one: two identical springs in series give half the constant.

### Example 4: your turn

You now hang the same basket ($24\,\mathrm{N}$) on a crossbar that hangs from the same two springs in parallel. You hang the basket closer to the stiffer spring, so that the crossbar stays horizontal. By how much does the basket go down?

**Podatki:** $F = 24\,\mathrm{N}$, $k_1 = 300\,\mathrm{N/m}$, $k_2 = 600\,\mathrm{N/m}$, parallel connection
**Iščemo:** the extension $x$

:::formula
$k_\mathrm{v} = k_1 + k_2$, then $x = \dfrac{F}{k_\mathrm{v}}$
:::

**Rešitev:**

1. The springs stretch equally and the force is shared, so we add the constants: $k_\mathrm{v} = 300\,\mathrm{N/m} + 600\,\mathrm{N/m} = 900\,\mathrm{N/m}$.
2. Calculate the extension yourself, then check:

:::premisli
What is $x = \dfrac{24\,\mathrm{N}}{900\,\mathrm{N/m}}$ in centimetres?
---
$x \approx 0.027\,\mathrm{m} \approx 2.7\,\mathrm{cm}$. That is more than four times less than for the series connection ($12\,\mathrm{cm}$). The force is shared in the ratio of the constants: the stiffer spring carries $600 \cdot 0.0267 \approx 16\,\mathrm{N}$, the softer one $8\,\mathrm{N}$.
:::

## Pogoste napake

- **Length instead of extension.** A spring is $10\,\mathrm{cm}$ long without a load and $14\,\mathrm{cm}$ with a load. Anyone who puts $14\,\mathrm{cm}$ into $F = k\,x$ thinks that $x$ is the length of the spring. But the force is proportional to the **increase in length**: $x = 4\,\mathrm{cm}$.
- **Mass instead of force.** For a pot of $1.2\,\mathrm{kg}$ and an extension of $0.04\,\mathrm{m}$ some people calculate $\dfrac{1.2}{0.04} = 30$ and write $30\,\mathrm{N/m}$. Mass is not a force. The spring is pulled by the weight $m\,g$, so the correct value is approximately $290\,\mathrm{N/m}$.
- **Centimetres in a formula with N/m.** Anyone who puts in $3\,\mathrm{cm}$ as $3$ gets a force that is a hundred times too large. Convert into metres before calculating.
- **“More springs, always stiffer.”** This is Jan's mistake. It is true only for a parallel connection. In a series connection each spring carries the whole load and the extensions add up, so the combination is softer.
- **Hooke's law without a limit.** Direct proportionality holds only up to the elastic limit. An overloaded spring stays permanently longer; during the overloading the force is no longer proportional to the extension, and predictions with the original length and $k$ no longer hold.

## Povzetek

- The extension $x$ is the increase in the length of a spring compared with its length without a load.
- Hooke's law: $F = k\,x$; force and extension are directly proportional, and the $F(x)$ graph is a straight line through the origin.
- The spring constant $k$ in $\mathrm{N/m}$ tells you how stiff the spring is.
- The law holds up to the elastic limit; beyond it the spring stays permanently deformed.
- Parallel connection: the same extension, the forces add up, $k_\mathrm{v} = k_1 + k_2$ (stiffer).
- Series connection: the same force, the extensions add up, $\dfrac{1}{k_\mathrm{z}} = \dfrac{1}{k_1} + \dfrac{1}{k_2}$ (softer).
- Before calculating: convert mass into weight $m\,g$ and centimetres into metres.

## Drugače: Korak za korakom s številkami

Let us take a spring with $k = 200\,\mathrm{N/m}$ and a load of $6\,\mathrm{N}$.

1. One spring: $x = \dfrac{6\,\mathrm{N}}{200\,\mathrm{N/m}} = 0.03\,\mathrm{m}$, that is $3\,\mathrm{cm}$.
2. Two such springs in series: each carries $6\,\mathrm{N}$ and stretches by $3\,\mathrm{cm}$. In total $6\,\mathrm{cm}$. A force of $6\,\mathrm{N}$ and an extension of $0.06\,\mathrm{m}$ give $k_\mathrm{z} = 100\,\mathrm{N/m}$, half as much.
3. Two such springs in parallel: each carries half, $3\,\mathrm{N}$, and stretches by $1.5\,\mathrm{cm}$. A force of $6\,\mathrm{N}$ and an extension of $0.015\,\mathrm{m}$ give $k_\mathrm{v} = 400\,\mathrm{N/m}$, twice as much.

| connection | force on a spring | extension | $k$ [N/m] |
|---|---|---|---|
| single | 6 N | 3 cm | 200 |
| in series | 6 N | 6 cm | 100 |
| in parallel | 3 N | 1.5 cm | 400 |

You do not need to learn the rules by heart: ask yourself what is the same in the connection (the force or the extension), and the rest follows.

## Drugače: Kot zgodba

Meta the cook fixed a spring with a hook above the worktop in the pantry, so that she could quickly weigh how much garlic and vegetables she had. First she hung up a braided string of garlic with a mass of half a kilogram. The spring stretched by two centimetres. “Good,” she said to herself, “half a kilogram, two centimetres.”

The next day she hung up a bag of carrots with a mass of $2\,\mathrm{kg}$, four times more than the garlic. The spring stretched by eight centimetres, four times more. Two measurements were not enough for her, so she also hung up a kilogram of flour: four centimetres, the same relationship again. Meta drew a scale on the wall next to the spring: every centimetre means a quarter of a kilogram. Without any calculation she had discovered Hooke's law.

Then an apprentice hung a sack of potatoes of $20\,\mathrm{kg}$ on the hook. The spring stretched almost to the floor. When they took the sack off, it no longer shrank back to its original length. From then on the scale on the wall was wrong: the apprentice had stretched the spring beyond its elastic limit.

Meta bought a new spring. Because it seemed too soft to her, she hung another identical one next to it and hung the load on a crossbar between them. Now each carried half, and the combination was twice as stiff as one spring, exactly as she wanted.

## Preveri se

? Which statement about Hooke's law is correct?
- The force is directly proportional to the total length of the spring.
~ The proportionality holds for the extension, not for the length. An unloaded spring has a length, but the force on it is zero.
+ The force is directly proportional to the extension, as long as we do not exceed the elastic limit.
- The law holds for any force, even if the spring stays permanently longer.
~ When a spring stays longer, the elastic limit has been exceeded and direct proportionality no longer holds.
- A larger spring constant means that the spring stretches more for the same force.
~ Just the opposite: a large $k$ means a stiff spring that stretches less for the same force.
> $F = k\,x$ holds in the elastic region; $x$ is the increase in length compared with the length without a load.

? The graph shows how the force $F$ stretches springs A and B. Read the spring constant of spring A from the graph and enter it in $\mathrm{N/m}$.
:::risba graf
opis: A graph of the force F in newtons (0 to 12) against the extension x in centimetres (0 to 10). Line A passes through the origin and through the marked point at an extension of 4 cm and a force of 10 N. Line B passes through the origin and the point at 10 cm and 10 N.
x: 0 .. 10 | 1 | x (cm)
y: 0 .. 12 | 2 | F (N)
f: 2,5*x | modra | 0 .. 4,8
f: x | oranžna črtkano
črta: 0; 10 -> 4; 10 -> 4; 0 | siva črtkano
točka: 4; 10
napis: 4,8; 12 | A | levo | modra
napis: 10; 8,6 | B | levo | oranžna
:::
= 250 N/m | 5
~ 2.5 | That is $\dfrac{10}{4}$ in $\mathrm{N/cm}$. Convert the extension into metres: $4\,\mathrm{cm} = 0.04\,\mathrm{m}$.
~ 0.004 | That is $\dfrac{x}{F}$, division the wrong way round. The force is in the numerator: $k = \dfrac{F}{x}$.
~ 40 | That is $10 \cdot 4$. The constant is the quotient of the force and the extension, not the product.
~ 100 | That is spring B, not A: at $10\,\mathrm{N}$ it stretches by $10\,\mathrm{cm}$.
> From the graph: at $x = 4\,\mathrm{cm} = 0.04\,\mathrm{m}$ we have $F = 10\,\mathrm{N}$, so $k = \dfrac{10\,\mathrm{N}}{0.04\,\mathrm{m}} = 250\,\mathrm{N/m}$.

? Luka solved a problem: “Two identical springs with $k = 200\,\mathrm{N/m}$ are connected in series. The total constant is $200 + 200 = 400\,\mathrm{N/m}$, and a load of $6\,\mathrm{N}$ stretches them by $1.5\,\mathrm{cm}$.” Where is the mistake?
- There is no mistake; the constants add up in every connection.
~ They add up only in a parallel connection. In a series connection each spring carries the whole load.
- He converted the units wrongly; the correct value is $0.15\,\mathrm{cm}$.
~ The conversion is correct: $\dfrac{6}{400}\,\mathrm{m} = 1.5\,\mathrm{cm}$. The mistake is already in the constant.
+ For a series connection $k_\mathrm{z} = 100\,\mathrm{N/m}$, so the extension is $6\,\mathrm{cm}$.
- The correct value would be $k_\mathrm{z} = 200\,\mathrm{N/m}$, because the springs are identical.
~ Two identical springs together are not the same as one: the extensions add up and the constant is halved.
> $\dfrac{1}{k_\mathrm{z}} = \dfrac{1}{200} + \dfrac{1}{200}$, so $k_\mathrm{z} = 100\,\mathrm{N/m}$ and $x = \dfrac{6\,\mathrm{N}}{100\,\mathrm{N/m}} = 0.06\,\mathrm{m}$.

? You hang the same load on each combination of identical springs with $k = 200\,\mathrm{N/m}$. Put the combinations in order from the smallest to the largest extension.
1. two springs in parallel
2. one spring
3. two springs in series
4. three springs in series
> A smaller extension means a stiffer spring. In parallel: $k = 400\,\mathrm{N/m}$; one: $200\,\mathrm{N/m}$; two in series: $100\,\mathrm{N/m}$; three in series: $\dfrac{1}{k} = \dfrac{3}{200}$, so $k \approx 67\,\mathrm{N/m}$. In a series connection each added spring stretches by the same amount, so the extension grows.

? Someone hangs a sack that is too heavy on old kitchen scales with a spring. When they take it off, the pointer no longer shows zero but a few grams. What has happened?
+ The spring was stretched beyond its elastic limit and stayed permanently longer.
- The spring now has a larger spring constant, so it shows more.
~ Without a load the extension is zero for any $k$, so a different $k$ does not shift the zero. A shifted zero means that the spring is permanently longer.
- The spring has become softer, so it stretches all by itself.
~ Without a force there is no extension, however soft the spring is. The pointer has shifted because the spring is permanently longer.
> Beyond the elastic limit a spring does not return to its original shape: it stays permanently longer, so the zero has shifted and from now on the scales show wrong values.

? You hang a bag of flour with a mass of $1.5\,\mathrm{kg}$ on a crossbar that hangs from two parallel springs with $300\,\mathrm{N/m}$ and $600\,\mathrm{N/m}$. The crossbar stays horizontal. By how many centimetres does the bag go down? Use $g = 9.81\,\mathrm{m/s^2}$.
= 1.6 cm | 0.05
~ 7.4 | You used the series formula, $k_\mathrm{z} = 200\,\mathrm{N/m}$. The springs are in parallel: $k_\mathrm{v} = 300 + 600 = 900\,\mathrm{N/m}$.
~ 0.17 | You divided the mass instead of the weight: $\dfrac{1.5}{900}\,\mathrm{m}$. The weight $m\,g = 14.715\,\mathrm{N}$ acts on the springs.
~ 0.016 | That is the result in metres. The question asks for centimetres: multiply by $100$.
> $F = m\,g = 1.5\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2} = 14.715\,\mathrm{N}$; $k_\mathrm{v} = 900\,\mathrm{N/m}$; $x = \dfrac{14.715\,\mathrm{N}}{900\,\mathrm{N/m}} \approx 0.016\,\mathrm{m} \approx 1.6\,\mathrm{cm}$ (to two significant figures, as the mass is given).

:::simboli
F | force on the spring | F = k\,x | N | for a hanging load equal to the weight
k | spring constant (stiffness of the spring) | k = \frac{F}{x} | N/m | a larger $k$ means a stiffer spring
x | extension | x = \frac{F}{k} | m | increase in length (compression when squeezed), not the length of the spring
F_\mathrm{g} | weight | F_\mathrm{g} = m\,g | N
m | mass | | kg
g | acceleration due to gravity | | m/s^2 | $9.81\,\mathrm{m/s^2}$
k_1, k_2 | constants of the individual springs | | N/m
F_1, F_2 | forces on the individual springs | F_1 = k_1\,x | N | in a parallel connection
x_1, x_2 | extensions of the individual springs | x_1 = \frac{F}{k_1} | m | in a series connection
k_\mathrm{v} | constant of the parallel connection | k_\mathrm{v} = k_1 + k_2 | N/m
k_\mathrm{z} | constant of the series connection | k_\mathrm{z} = \frac{k_1 k_2}{k_1 + k_2} | N/m | for two springs; in general $\frac{1}{k_\mathrm{z}} = \frac{1}{k_1} + \frac{1}{k_2} + \dots$
k_\mathrm{z}' | desired constant of the combination | | N/m | the reverse in Example 3
k_2' | constant of the new lower spring | \frac{1}{k_2'} = \frac{1}{k_\mathrm{z}'} - \frac{1}{k_1} | N/m | the reverse in Example 3
:::

<<RACUN
vrednost: 0.8*100 | 80
vrednost: 6/0.8 | 7.5
vrednost: 400/80 | 5
vrednost: 800/70000*100 | 1.14
vrednost: 400*0.03 | 12
vrednost: 1.2*9.81/0.040 | 294.3
vrednost: 1200*9.81 | 11772
vrednost: 1200*9.81/4 | 2943
vrednost: 2943/0.042 | 70071.43
vrednost: 1/(1/150-1/300) | 300
vrednost: 1200/1000 | 1.2
vrednost: 1200*(400+600)/(400*600) | 5
vrednost: 400*600/(400+600) | 240
vrednost: 400*900/(400+900) | 276.92
vrednost: 24/300 | 0.08
vrednost: 24/600 | 0.04
vrednost: 300*600/(300+600) | 200
vrednost: 24/200 | 0.12
vrednost: 24/(300+600)*100 | 2.67
vrednost: 10/0.04 | 250
vrednost: 1/(3/200) | 66.67
vrednost: 1.5*9.81 | 14.715
vrednost: 1.5*9.81/900*100 | 1.635
vrednost: 1.5*9.81/200*100 | 7.36
vrednost: 24*600/900 | 16
vrednost: 24*300/900 | 8
vrednost: 6/(200+200) | 0.015
enote: 70*N/mm | 70000*N/m
>>
