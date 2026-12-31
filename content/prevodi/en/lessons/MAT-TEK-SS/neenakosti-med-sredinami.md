---
izvirnik: 5fe2142d0940
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On a piano, find the note A with the frequency $220\,\mathrm{Hz}$ and the A an octave higher, $440\,\mathrm{Hz}$. There are twelve semitones between them. The key exactly in the middle, six semitones from each, is D sharp. What is its frequency?

The first answer is almost always $330\,\mathrm{Hz}$, the average. Wrong. D sharp has about $311\,\mathrm{Hz}$. The note with $330\,\mathrm{Hz}$ is E, which is seven semitones above the lower A. This is because the ear does not hear differences between frequencies but ratios: $311 : 220$ is almost exactly equal to $440 : 311$.

So we have two different “means” of the same two numbers, and one is always smaller than the other. In competitions this inequality and its relatives are the main tool when you are looking for the largest or smallest value of an expression or proving an inequality.

## Razlaga

**1. Four means on a line.** Take the numbers $2$ and $8$ and find four different “means”:

- the **arithmetic mean** $A$: it is as far from $2$ to it as from it to $8$. This is $5$.
- the **geometric mean** $G$: you multiply by the same factor to get from $2$ to it as from it to $8$. This is $4$, because $2 \cdot 2 = 4$ and $4 \cdot 2 = 8$.
- the **harmonic mean** $H$: its reciprocal is the arithmetic mean of the reciprocals $\frac12$ and $\frac18$. This is $3.2$.
- the **quadratic mean** $K$: its square is the arithmetic mean of the squares $4$ and $64$. This is $\sqrt{34} \approx 5.83$.

:::risba premica
opis: A number line from 1 to 9. The numbers a = 2 and b = 8 are marked, and between them the four means, in order from the left: H = 3.2, G = 4, A = 5 and K ≈ 5.83.
od: 1
do: 9
točka: 2 | a
točka: 8 | b
točka: 3,2 | H
točka: 4 | G
točka: 5 | A
točka: 5,83 | K
:::

All four lie between $2$ and $8$. The order from the left is $H$, $G$, $A$, $K$.

**2. A table for several pairs.** Is this order a coincidence? Look at some other pairs too:

| numbers | $H$ | $G$ | $A$ |
|---|---|---|---|
| $2$ and $8$ | $3.2$ | $4$ | $5$ |
| $3$ and $12$ | $4.8$ | $6$ | $7.5$ |
| $1$ and $9$ | $1.8$ | $3$ | $5$ |
| $4$ and $4$ | $4$ | $4$ | $4$ |

In every row $H \le G \le A$ holds. When the numbers are equal, all the means merge into one.

:::premisli
The pairs $2$ and $8$, and $1$ and $9$, have the same arithmetic mean $5$, but the geometric means $4$ and $3$. Which pair of numbers with the sum $10$ has the largest geometric mean, and what is it?
---
The pair $5$ and $5$, where $G = A = 5$. For $1$ and $9$ we have $\sqrt{1 \cdot 9} = 3$, for $2$ and $8$ already $4$. With the same sum, the product is smaller when the numbers are further apart. So for a constant $A$, $G$ is largest when the numbers are equal.
:::

**3. A picture on a semicircle.** Divide a line segment of length $a + b = 10$ with the point $C$ into the parts $a = 8$ and $b = 2$. Draw a semicircle with centre $O$ above it.

:::risba skica
opis: A semicircle over the diameter PQ of length 10 with centre O. The point C divides the diameter into PC = a = 8 and CQ = b = 2. The vertical line segment CD up to the arc is 4 long (the geometric mean G). The radius OD is 5 long (the arithmetic mean A). A perpendicular is dropped from C to OD with its foot at E; DE is 3.2 long (the harmonic mean H). The line segment CT to the top T above the centre is √34 ≈ 5.83 long (the quadratic mean K).
območje: -0,5; -1 .. 10,5; 5,8
enota: 28
črta: 0; 0 -> 10; 0
črta: 10; 0 -> 9,83; 1,29 -> 9,33; 2,5 -> 8,54; 3,54 -> 7,5; 4,33 -> 6,29; 4,83 -> 5; 5 -> 3,71; 4,83 -> 2,5; 4,33 -> 1,46; 3,54 -> 0,67; 2,5 -> 0,17; 1,29 -> 0; 0 | siva
črta: 5; 0 -> 6,08; 1,44 | oranžna debelo
črta: 6,08; 1,44 -> 8; 4 | zelena debelo
črta: 8; 0 -> 8; 4 | modra debelo
črta: 8; 0 -> 6,08; 1,44 | siva črtkano
črta: 8; 0 -> 5; 5 | rdeča črtkano
črta: 5; 0 -> 5; 5 | siva črtkano
točka: 0; 0 | P | pod
točka: 10; 0 | Q | pod
točka: 5; 0 | O | pod
točka: 8; 0 | C | pod
točka: 8; 4 | D | desno
točka: 6,08; 1,44 | E | levo
točka: 5; 5 | T | nad
napis: 2,5; 0,3 | a | nad
napis: 9; 0,3 | b | nad
napis: 8; 2 | G | desno
napis: 7,04; 2,72 | H | levo
napis: 5,5; 0,7 | A | levo
napis: 6,8; 2 | K | desno
:::

Read the picture:

- The radius $OD$ is half of the diameter, so $\frac{a + b}{2} = 5$: this is $A$.
- The altitude $CD$ is, by the altitude theorem in the right-angled triangle $PDQ$ (the angle at $D$ is a right angle by Thales), equal to $\sqrt{ab} = 4$: this is $G$.
- The segment $DE$ is, by Euclid's theorem for a shorter side in the triangle $OCD$, equal to $\frac{CD^2}{OD} = \frac{16}{5} = 3.2$: this is $H$.
- The line segment $CT$ is the hypotenuse of the triangle $OCT$ and measures $\sqrt{34}$: this is $K$.

Now you can see the order without calculating. $CD$ is a shorter side and $OD$ the hypotenuse of the triangle $OCD$, so $G \le A$. $DE$ is a shorter side and $CD$ the hypotenuse of the triangle $CED$, so $H \le G$. $OT = A$ is a shorter side and $CT$ the hypotenuse, so $A \le K$. Equality occurs only when $C$ falls on $O$, that is when $a = b$.

In the simulation below, “AM ≥ GM ≥ HM on a semicircle”, set the sliders to $a = b$, then move one of them slowly. Watch how the columns of the means move apart but never change their order.

:::premisli
In your mind, move the point $C$ almost to $Q$. What happens to the lengths $CD$ and $OD$? Is there anywhere on the diameter where $CD$ can exceed $OD$?
---
$G$ is the vertical half of the chord through $C$, and $A$ is the radius. No point of the arc is further from the diameter than the radius, so $CD \le OD$. Near the edge $CD$ is almost $0$, but the radius stays $5$.
:::

**4. Symbols.** For positive numbers $a$ and $b$ the means are

$$A = \frac{a + b}{2}$$

$$G = \sqrt{ab}$$

$$H = \frac{2ab}{a + b}$$

$$K = \sqrt{\frac{a^2 + b^2}{2}}$$

and we always have

$$H \le G \le A \le K$$

Equality in any inequality of the chain holds exactly when $a = b$. The inequality $A \ge G$ is called the **AM-GM inequality** (from *arithmetic mean* and *geometric mean*). The algebraic proof is one line: from $(\sqrt a - \sqrt b)^2 \ge 0$ it follows that $a + b \ge 2\sqrt{ab}$.

For $n$ positive numbers $a_1, a_2, \dots, a_n$ the same is true:

$$\frac{a_1 + \dots + a_n}{n} \ge \sqrt[n]{a_1 \cdots a_n}$$

with equality exactly when $a_1 = a_2 = \dots = a_n$. In competitions you use it in two ways. If the **product is constant**, the sum is smallest when the terms are equal. If the **sum is constant**, the product is largest when the terms are equal. Each time, though, check that equality can really occur.

## Rešeni primeri

### Example 1: the smallest sum for a constant product

Find the smallest value of the expression $x + \frac{9}{x}$ for $x > 0$.

**Podatki:** the expression $x + \frac{9}{x}$, the condition $x > 0$
**Iščemo:** the smallest value and the $x$ at which it occurs

:::formula
$u + w \ge 2\sqrt{uw}$ for $u, w > 0$, equality when $u = w$
:::

**Rešitev:**

1. Both terms are positive and their product $x \cdot \frac{9}{x} = 9$ is constant. So AM-GM is the right tool.
2. $x + \frac{9}{x} \ge 2\sqrt{9} = 6$.
3. Equality: $x = \frac{9}{x}$, so $x^2 = 9$ and $x = 3$, because $x$ is positive.
4. We check: $3 + \frac{9}{3} = 6$. The bound $6$ really is reached.
5. Answer: the smallest value is $6$, at $x = 3$.

### Example 2: a speaker cabinet

A carpenter puts together the frame of a speaker cabinet in the shape of a cuboid. For all $12$ edges he uses $240\,\mathrm{cm}$ of wooden strips. What is the largest possible volume of the cabinet?

**Podatki:** sum of all the edges $4(a + b + c) = 240\,\mathrm{cm}$; edges $a, b, c > 0$
**Iščemo:** the largest volume $V = abc$

:::formula
$\frac{a + b + c}{3} \ge \sqrt[3]{abc}$, so $abc \le \left(\frac{a + b + c}{3}\right)^3$
:::

**Rešitev:**

1. Length, width and height together: $a + b + c = 240 : 4 = 60\,\mathrm{cm}$, because each edge appears four times.
2. The sum is constant, so look for the largest product with AM-GM: $\frac{a + b + c}{3} = 20\,\mathrm{cm}$.
3. $V = abc \le 20^3 = 8000\,\mathrm{cm^3}$.
4. Equality when $a = b = c = 20\,\mathrm{cm}$; this is a cube, which the carpenter can put together.
5. Answer: the largest volume is $8000\,\mathrm{cm^3}$, that is $8\,\mathrm{L}$, for a cube with the edge $20\,\mathrm{cm}$.

### Example 3: a proof in two steps

Prove that for positive numbers $a$, $b$, $c$ we have $(a + b)(b + c)(c + a) \ge 8abc$. When does equality hold?

**Podatki:** $a, b, c > 0$
**Iščemo:** a proof of the inequality and the condition for equality

:::formula
$u + w \ge 2\sqrt{uw}$ for $u, w > 0$
:::

**Rešitev:**

1. AM-GM for each bracket separately: $a + b \ge 2\sqrt{ab}$, $b + c \ge 2\sqrt{bc}$, $c + a \ge 2\sqrt{ca}$.
2. All the sides are positive, so we may multiply the inequalities together: $(a + b)(b + c)(c + a) \ge 8\sqrt{ab \cdot bc \cdot ca}$.
3. Under the root we have $a^2b^2c^2$, so the right-hand side is $8abc$.
4. Equality would have to hold in all three steps at the same time: $a = b$, $b = c$ and $c = a$, so $a = b = c$. Check for $a = b = c = 1$: $2 \cdot 2 \cdot 2 = 8$.
5. Answer: the inequality holds for all positive $a$, $b$, $c$; equality exactly when $a = b = c$.

### Example 4 – your turn

Positive numbers $x$ and $y$ have the sum $x + y = 1$. Find the smallest value of $\frac{1}{x} + \frac{1}{y}$.

**Podatki:** $x, y > 0$, $x + y = 1$
**Iščemo:** the smallest value of $\frac1x + \frac1y$

:::formula
$H \le A$: $\frac{2}{\frac1x + \frac1y} \le \frac{x + y}{2}$
:::

**Rešitev:**

1. The right-hand side is $\frac{x + y}{2} = \frac12$.
2. From $\frac{2}{\frac1x + \frac1y} \le \frac12$ express $\frac1x + \frac1y$ and find out when equality holds.

:::premisli
What is the smallest value, and for which $x$, $y$ does it occur?
---
We take reciprocals in the inequality (both sides are positive): $\frac1x + \frac1y \ge 4$. Equality when $x = y = \frac12$, where $\frac{1}{1/2} + \frac{1}{1/2} = 4$. The smallest value is $4$.
:::

## Pogoste napake

- **Negative numbers.** Wrong: “$x + \frac1x \ge 2$ for every $x \ne 0$.” For $x = -1$ the sum is $-2$. AM-GM holds only for non-negative numbers. The root $\sqrt{x \cdot \frac1x} = 1$ does exist here, but the inequality does not hold.
- **The product is not constant.** Wrong: “$x^2 + \frac1x \ge 2\sqrt{x}$, so the smallest value is $2\sqrt{x}$.” The right-hand side changes with $x$, so it is not a bound. Correction: split the terms so that the product is constant, e.g. $x^2 + \frac{1}{2x} + \frac{1}{2x}$, where the product is $\frac14$.
- **Equality cannot be reached.** Wrong: “For $x \ge 3$ we have $x + \frac4x \ge 4$, so the smallest value is $4$.” Equality requires $x = 2$, which is not allowed. The inequality is true, but $4$ is not reached; the real minimum is $3 + \frac43 = \frac{13}{3}$. Correction: always find out when equality holds, and check that it is allowed.
- **The middle of two notes is the average.** Wrong: “The note in the middle between $220\,\mathrm{Hz}$ and $440\,\mathrm{Hz}$ has $330\,\mathrm{Hz}$.” The ear hears ratios, so the middle in pitch is $G = \sqrt{220 \cdot 440} \approx 311\,\mathrm{Hz}$.
- **The order mixed up.** Wrong: “For a constant sum the product stays the same” or “$G$ can be larger than $A$”. It is always $H \le G \le A \le K$; for a constant sum the product increases as the numbers get closer together.

## Povzetek

- The means of positive $a$, $b$: $H = \frac{2ab}{a+b}$, $G = \sqrt{ab}$, $A = \frac{a+b}{2}$, $K = \sqrt{\frac{a^2+b^2}{2}}$. Always $H \le G \le A \le K$, equality exactly when $a = b$.
- On the semicircle over $a + b$: $A$ is the radius, $G$ the altitude at the point of division, $H$ its projection onto the radius.
- AM-GM for $n$ positive numbers: $\frac{a_1 + \dots + a_n}{n} \ge \sqrt[n]{a_1 \cdots a_n}$, equality when the terms are equal.
- Constant product: the sum is smallest when the terms are equal. Constant sum: the product is largest when the terms are equal.
- The bound from the inequality is the smallest or largest value only if equality really occurs in the allowed range.
- For notes, the middle in pitch is the geometric mean of the frequencies.

## Drugače: Z analogijo

An amplifier has two stages: the first amplifies the signal $2$ times, the second $8$ times, together $16$ times. What would the gain of each stage be if they were equal? Not $5$ times, since $5 \cdot 5 = 25$. The correct answer is $4$ times, because $4 \cdot 4 = 16$.

For addition, the “average step” is the arithmetic mean; for multiplication, it is the geometric mean. The keys of a piano are like the stages of an amplifier: each semitone multiplies the frequency by the same factor. That is why the middle key is the geometric mean, not the arithmetic one.

## Drugače: Iz vsakdanjega življenja

A bus goes uphill at $40\,\mathrm{km/h}$ and back along the same road at $60\,\mathrm{km/h}$. The average speed is not $50\,\mathrm{km/h}$ but the harmonic mean $\frac{2 \cdot 40 \cdot 60}{40 + 60} = 48\,\mathrm{km/h}$. The slower part takes longer, so it counts for more.

With $40\,\mathrm{m}$ of fence you enclose a rectangular garden. Half of the perimeter is $20\,\mathrm{m}$, so $a + b = 20\,\mathrm{m}$. The area $ab$ is largest when $a = b = 10\,\mathrm{m}$: a square with $100\,\mathrm{m^2}$. A garden of $5\,\mathrm{m} \times 15\,\mathrm{m}$ has only $75\,\mathrm{m^2}$.

## Preveri se

? The picture shows a semicircle over the diameter $PQ$, which the point $C$ divides into $PC = a$ and $CQ = b$. Which line segment represents the geometric mean of the numbers $a$ and $b$?
:::risba skica
opis: A semicircle over the diameter PQ with centre O. The point C divides the diameter into PC = a and CQ = b, where a is larger. A vertical line segment goes from C to the point D on the arc. The radius OD is drawn, and on it the point E, the foot of the perpendicular from C.
območje: -0,5; -1 .. 10,5; 5,5
enota: 28
črta: 0; 0 -> 10; 0
črta: 10; 0 -> 9,83; 1,29 -> 9,33; 2,5 -> 8,54; 3,54 -> 7,5; 4,33 -> 6,29; 4,83 -> 5; 5 -> 3,71; 4,83 -> 2,5; 4,33 -> 1,46; 3,54 -> 0,67; 2,5 -> 0,17; 1,29 -> 0; 0 | siva
črta: 5; 0 -> 9; 3 | debelo
črta: 9; 0 -> 9; 3 | debelo
črta: 9; 0 -> 7,56; 1,92 | črtkano
točka: 0; 0 | P | pod
točka: 10; 0 | Q | pod
točka: 5; 0 | O | pod
točka: 9; 0 | C | pod
točka: 9; 3 | D | nad
točka: 7,56; 1,92 | E | levo
:::
- $OD$
~ $OD$ is the radius, so half of the diameter $\frac{a+b}{2}$: this is the arithmetic mean.
+ $CD$
- $DE$
~ $DE$ is the projection of $CD$ onto the radius, shorter than $CD$: this is the harmonic mean.
- $PC$
~ $PC$ is just the number $a$, not a mean.
> By the altitude theorem in the right-angled triangle $PDQ$ we have $CD^2 = PC \cdot CQ = ab$, so $CD = \sqrt{ab}$.

? For the numbers $1$ and $9$, order the means from the smallest to the largest.
1. $\frac{2 \cdot 1 \cdot 9}{1 + 9}$
2. $\sqrt{1 \cdot 9}$
3. $\frac{1 + 9}{2}$
4. $\sqrt{\frac{1^2 + 9^2}{2}}$
> $H = 1.8$, $G = 3$, $A = 5$, $K = \sqrt{41} \approx 6.40$. The order $H \le G \le A \le K$ holds for any positive numbers.

? The sum $a + b = 10$ stays the same, while the numbers $a$ and $b$ get closer together: $1$ and $9$, then $3$ and $7$, then $5$ and $5$. What happens to the product $ab$?
- It stays the same, because the sum is the same.
~ A constant sum does not mean a constant product: $1 \cdot 9 = 9$, $3 \cdot 7 = 21$.
- It decreases, because the larger number gets smaller.
~ The larger number does get smaller, but the smaller one grows faster in proportion. Calculate: $9$, $21$, $25$.
+ It increases and is largest, $25$, when $a = b = 5$.
> For a constant $A = 5$ we have $G = \sqrt{ab} \le 5$, with equality when $a = b$. So $ab \le 25$.

? What is the smallest value of the expression $4x + \frac{25}{x}$ for $x > 0$?
= 20
~ 10 | You calculated only $\sqrt{4x \cdot \frac{25}{x}} = 10$. AM-GM gives $u + w \ge 2\sqrt{uw}$; the factor $2$ is missing.
~ 29 | You substituted $x = 1$. The smallest value comes from the equality $4x = \frac{25}{x}$, so $x = 2.5$.
> The product of the terms is $100$, so $4x + \frac{25}{x} \ge 2\sqrt{100} = 20$. Equality when $4x = \frac{25}{x}$, that is $x = 2.5$.

? A guitarist is looking for the note that is exactly in the middle in pitch between the notes with the frequencies $200\,\mathrm{Hz}$ and $800\,\mathrm{Hz}$. What is its frequency?
- $500\,\mathrm{Hz}$
~ This is the arithmetic mean. The ear hears ratios, so the middle is the geometric mean.
- $320\,\mathrm{Hz}$
~ This is the harmonic mean $\frac{2 \cdot 200 \cdot 800}{1000}$. It gives a note that is closer to the lower one.
+ $400\,\mathrm{Hz}$
> $\sqrt{200 \cdot 800} = 400\,\mathrm{Hz}$: from $200$ to $400$ and from $400$ to $800$ the frequency doubles, each time by an octave.

<<RACUN
vrednost: 2*2*8/(2+8) | 3.2
vrednost: sqrt(2*8) | 4
vrednost: sqrt((2^2+8^2)/2) | 5.83
vrednost: 2*3*12/(3+12) | 4.8
vrednost: sqrt(220*440) | 311.1
vrednost: 16/5 | 3.2
resi: x+9/x=6 | x | 3
vrednost: (240/4/3)^3 | 8000
enako: (a+b)*(b+c)*(c+a)-8*a*b*c | a*(b-c)^2+b*(c-a)^2+c*(a-b)^2
resi: 1/x+1/(1-x)=4 | x | 1/2
vrednost: 3+4/3 | 13/3
vrednost: 2*sqrt(4*25) | 20
resi: 4*x=25/x | x | -5/2, 5/2
vrednost: 2*1*9/(1+9) | 1.8
vrednost: sqrt((1^2+9^2)/2) | 6.40
vrednost: sqrt(200*800) | 400
vrednost: 2*40*60/(40+60) | 48
>>

:::simboli
a, b | positive numbers whose means we are looking for | | |
A | arithmetic mean | A = \frac{a + b}{2} | | radius of the semicircle over $a + b$
G | geometric mean | G = \sqrt{ab} | | altitude at the point of division
H | harmonic mean | H = \frac{2ab}{a + b} | | $\frac{1}{H}$ is the average of $\frac1a$ and $\frac1b$
K | quadratic mean | K = \sqrt{\frac{a^2 + b^2}{2}} | |
a_1, a_n | positive numbers in the AM-GM inequality | | |
n | number of terms | | |
u, w | positive terms of a sum | | |
x, y | positive variables | | |
c | the third edge of the cuboid or the third number | | |
V | volume of the cabinet | V = abc | cm^3 |
:::
