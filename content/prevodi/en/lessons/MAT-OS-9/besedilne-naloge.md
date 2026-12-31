---
izvirnik: af5175fc30b8
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Two stories from a health centre:

- A patient is given an infusion. The bag contains $500\,\mathrm{ml}$ of solution, and $40\,\mathrm{ml}$ flows out every hour. The nurse sees that there is still $180\,\mathrm{ml}$ in the bag. For how many hours has the infusion been running?
- A grandmother gets a box of $20$ tablets and takes $2$ a day. When she has $6$ tablets left, she must go for a new prescription. In how many days will that be?

The first is about millilitres and hours, the second about tablets and days. But the structure is the same. From the initial amount an equal part is taken away each time, and at the end a known number is left. What is unknown is how many times this has happened.

Once you notice this common idea, you write both stories with the same kind of equation. This is exactly what a word problem is: we translate the story into an equation, solve the equation and translate the result back into the story. You already know how to solve equations. Here you learn how to get them from the text in the first place.

## Razlaga

**The infusion, solved to the end.** We do not know for how many hours the infusion has been running. We denote this number by $x$ and write in words what it means: $x$ is the number of hours since the infusion started.

In one hour $40\,\mathrm{ml}$ flows out, so in $x$ hours $40x$ millilitres. $500 - 40x$ millilitres are left in the bag.

But the nurse saw what was left with her own eyes: $180\,\mathrm{ml}$. We know the same quantity, what is left in the bag, in two ways. So we set the two expressions equal:

$$500 - 40x = 180$$

We solve the equation like any other. We subtract $500$ from both sides: $-40x = 180 - 500$, so $-40x = -320$ and $x = 8$.

We do the check in the text: in $8$ hours $40 \cdot 8 = 320$ millilitres flow out, and $500 - 320 = 180$ millilitres are left. It is right. The infusion has been running for $8$ hours.

:::premisli
Now write the equation for the grandmother's tablets too. In what way is it similar to the equation for the infusion, and what is the solution?
---
$20 - 2x = 6$, where $x$ is the number of days. The form is the same: the initial amount minus (the amount per unit times $x$) is equal to what is left. Solution: $-2x = -14$, $x = 7$. Check: after $7$ days $20 - 14 = 6$ tablets are left.
:::

**From one example to a procedure.** We can repeat the steps that we took with the infusion in every word problem:

1. **Read** the problem and write down the data with units.
2. **Choose the unknown** and write in words what it means.
3. **Express** the other quantities with the unknown ($40x$ flows out, $500 - 40x$ is left).
4. **Find a quantity that you know in two ways** and set the two expressions equal. This is the equation.
5. **Solve** the equation. Get rid of fractions by multiplying by the lowest common multiple of the denominators.
6. **Check** the result in the text, not only in the equation. Does it make sense? Time cannot be negative, and there cannot be $2.5$ patients.
7. **Answer** with a full sentence and with a unit.

The fourth step is the hardest. Three common patterns help: *the parts together make the whole*, *start minus use is what is left* and *two distances together make the total distance*.

When translating words into symbols, use the table to help you:

| in the text | written as |
|---|---|
| $5$ more than $x$ | $x + 5$ |
| three times as much as $x$ | $3x$ |
| a third of $x$ | $\dfrac{x}{3}$ |
| is, amounts to, leaves | $=$ |

**Motion: meeting and catching up.** In these problems it is always true that distance $=$ speed $\cdot$ time, $s = v \cdot t$.

- *Meeting:* the vehicles travel towards each other. By the time they meet, together they have covered the whole distance $d$ between the two places: $v_1 t + v_2 t = d$.
- *Catching up:* the faster one travels behind the slower one, which has a lead of $d$. When it catches up, it has travelled $d$ more than the slower one: $v_1 t = d + v_2 t$.

Open the simulation “Motion: meeting and catching up” below and choose driving towards each other. On the graph of distance against time each vehicle draws its own line. The meeting is the point where the lines intersect. Then switch to catching up and set the same speed for both vehicles. Watch what happens to the lines.

:::premisli
Why is there no solution for catching up with equal speeds? What happens to the equation $v t = d + v t$?
---
The distance between the vehicles does not decrease, because both travel equally fast. In the equation we subtract $v t$ from both sides and $0 = d$ is left. This is not true, because $d > 0$, so the equation has no solution. On the graph the lines have the same gradient, they are parallel and never intersect.
:::

## Rešeni primeri

### Example 1: a baby grows (easier)

At birth a baby weighed $3.4\,\mathrm{kg}$. In the first months it gained approximately $0.7\,\mathrm{kg}$ every month. After how many months did it weigh $7.6\,\mathrm{kg}$?

**Podatki:** mass at birth $3.4\,\mathrm{kg}$, gain $0.7\,\mathrm{kg}$ per month, final mass $7.6\,\mathrm{kg}$
**Iščemo:** the number of months $x$

:::formula
mass at birth $+$ gain in $x$ months $=$ final mass:

$3.4 + 0.7x = 7.6$
:::

**Rešitev:**

1. The unknown: $x$ is the number of months.
2. In $x$ months the baby gains $0.7x$ kilograms, so it weighs $3.4 + 0.7x$ kilograms.
3. We also know this mass in another way, $7.6\,\mathrm{kg}$, so we write the equation from the formula.
4. We subtract $3.4$: $0.7x = 4.2$, because $7.6 - 3.4 = 4.2$.
5. We divide by $0.7$: $x = 6$, because $4.2 : 0.7 = 6$.
6. A check in the text: $3.4 + 0.7 \cdot 6 = 7.6$. It is right.
7. Answer: the baby weighed $7.6\,\mathrm{kg}$ after $6$ months.

### Example 2: fluids after an operation

After an operation a patient must drink enough fluids. In the morning he drank a third of all the fluid for that day, in the afternoon a quarter, and in the evening another $1\,\mathrm{l}$. How much fluid did he drink that day?

**Podatki:** in the morning $\dfrac{1}{3}$ of all the fluid, in the afternoon $\dfrac{1}{4}$ of all the fluid, in the evening $1\,\mathrm{l}$
**Iščemo:** all the fluid drunk $x$ (in litres)

:::formula
the parts together make the whole:

$\dfrac{x}{3} + \dfrac{x}{4} + 1 = x$
:::

**Rešitev:**

1. The unknown: $x$ is all the fluid for that day in litres.
2. The morning part is $\dfrac{x}{3}$, the afternoon part $\dfrac{x}{4}$, the evening part $1$. The sum of the three parts is all the fluid $x$.
3. The lowest common multiple of the denominators $3$ and $4$ is $12$. We multiply **every** term by it: $4x + 3x + 12 = 12x$.
4. We add $4x + 3x = 7x$ and get $7x + 12 = 12x$. We subtract $7x$ from both sides: $12 = 5x$.
5. We divide by $5$: $x = 2.4$, because $12 : 5 = 2.4$.
6. A check in the text: in the morning $2.4 : 3 = 0.8$ litres, in the afternoon $2.4 : 4 = 0.6$ litres, in the evening $1$ litre. Together $0.8 + 0.6 + 1 = 2.4$. It is right.
7. Answer: the patient drank $2.4\,\mathrm{l}$ of fluid that day.

### Example 3: the paramedics come to meet them (harder)

At $14.00$ a car with a patient leaves a village for the hospital, which is $60\,\mathrm{km}$ away. It travels at a speed of $60\,\mathrm{km/h}$. $10$ minutes later an ambulance is sent from the hospital to meet it, at a speed of $90\,\mathrm{km/h}$. At what time do they meet and how far from the village?

**Podatki:** distance $d = 60\,\mathrm{km}$, speed of the car $v_1 = 60\,\mathrm{km/h}$, speed of the ambulance $v_2 = 90\,\mathrm{km/h}$, delay $10\,\mathrm{min}$, departure of the car at $14.00$
**Iščemo:** the time of the meeting and the distance of the meeting place from the village

:::formula
$s = v \cdot t$; when they meet: distance of the car $+$ distance of the ambulance $= d$
:::

**Rešitev:**

1. The unknown: $t$ is the travel time of the car until the meeting, in hours. Since the speeds are in km/h, we convert the delay into hours too: $10\,\mathrm{min} = \dfrac{1}{6}\,\mathrm{h}$. The ambulance travels for $t - \dfrac{1}{6}$ hours.
2. The distances: the car travels $60t$ and the ambulance $90\left(t - \dfrac{1}{6}\right)$ kilometres.
3. Together they cover the whole distance: $60t + 90\left(t - \dfrac{1}{6}\right) = 60$.
4. We expand the brackets ($90 \cdot \dfrac{1}{6} = 15$): $60t + 90t - 15 = 60$, so $150t = 75$ and $t = 0.5$.
5. The car travels for half an hour, and they meet at $14.30$. By then the car has travelled $60 \cdot 0.5 = 30$ kilometres.
6. A check in the text: the ambulance travels for $20$ minutes, which is $\dfrac{1}{3}$ of an hour, and covers $90 \cdot \dfrac{1}{3} = 30$ kilometres. Together $30 + 30 = 60$. It is right.
7. Answer: they meet at $14.30$, $30\,\mathrm{km}$ from the village.

### Example 4: your turn – two boxes of tablets

Ana has $38$ tablets and takes $3$ a day. Bor has $24$ tablets and takes $1$ a day. In how many days will they have the same number of tablets?

**Podatki:** Ana $38$ tablets, $3$ a day; Bor $24$ tablets, $1$ a day
**Iščemo:** the number of days $x$ after which they have the same number of tablets

:::formula
Ana has $38 - 3x$ left, Bor $24 - x$; the two amounts are equal:

$38 - 3x = 24 - x$
:::

**Rešitev:**

1. The unknown: $x$ is the number of days.
2. Ana has $38 - 3x$ left, Bor $24 - x$. We are looking for the day when these amounts are equal, so we set them equal.
3. Solve the equation yourself and check the result in the text.

:::premisli
What is $x$ and how many tablets does each of them have then?
---
We add $3x$ and subtract $24$: $14 = 2x$, so $x = 7$. Check: Ana has $38 - 21 = 17$ tablets, Bor $24 - 7 = 17$ tablets. After $7$ days they each have $17$ tablets.
:::

## Pogoste napake

- **An unknown without a meaning and mixed units.** The pupil writes “$x$ = time” and in Example 3 writes $90(t - 10)$, because the delay is “$10$”. The speed is in km/h but the delay in minutes, so the result makes no sense. Correction: describe the unknown with its unit ($t$ in hours) and convert all the data into the same units: $10\,\mathrm{min} = \dfrac{1}{6}\,\mathrm{h}$.
- **Translating word for word.** “$40\,\mathrm{ml}$ flows out every hour, initially there is $500\,\mathrm{ml}$, $180\,\mathrm{ml}$ is left” is rewritten by the pupil as $40x - 500 = 180$, because the numbers follow in this order. But the order matters in subtraction. Correction: ask yourself what you are taking away from what. From the initial amount you take away what has flowed out: $500 - 40x$.
- **Speeds added when catching up.** The pupil thinks: “Both are travelling, so $v_1 + v_2$.” But when catching up they travel in the same direction, and the distance decreases only by the difference of the speeds. Correction: draw a sketch and write the distance of each one separately; the equation $v_1 t = d + v_2 t$ gives the difference by itself.
- **A check only in the equation.** If the equation is written incorrectly, its solution is still “right” for it. Correction: do the check in the text, with the actual quantities.
- **The answer is only a number.** In Example 3 the solution of the equation is $t = 0.5$, but the question is “at what time”. Correction: read the question once more and answer it, $14.30$.

## Povzetek

- We translate a word problem into an equation, solve it and translate the result back into the text.
- We choose the unknown and write in words what it means and in which unit it is.
- An equation arises when we write the same quantity in two ways: parts $=$ whole, start $-$ use $=$ what is left, distance $+$ distance $=$ total distance.
- Motion: $s = v \cdot t$. Meeting: $v_1 t + v_2 t = d$. Catching up: $v_1 t = d + v_2 t$. We convert everything to the same units (minutes into hours).
- We do the check in the text, and write the answer with a sentence and a unit. The solution must make sense.

## Drugače: Z analogijo

Solving a word problem is similar to the work of a doctor.

- **Examination.** The doctor first listens to the patient and writes down the symptoms. You read the problem and write down the data.
- **What we are looking for.** The doctor knows that they are looking for the cause of the trouble. You know which quantity you are looking for, and you give it the name $x$.
- **Diagnosis.** From the symptoms the doctor makes a diagnosis, one clear statement. From the data you make an equation. This is the most important step: a wrong diagnosis means the wrong treatment, even if the medicine is good.
- **Treatment.** The doctor prescribes medicine following a known procedure. You solve the equation with known rules.
- **Follow-up examination.** The doctor checks whether the patient really is better. You put the result into the text and check whether the story is right.

Just as a doctor does not forget the follow-up examination, you must not leave out the check. Only this shows whether the diagnosis, that is, the equation, was correct.

## Drugače: Bolj natančno

Each side of the equation is a description of the same quantity. If we write each side of the equation as a linear function, we get two lines. For Ana and Bor (Example 4) these are $y = -3x + 38$ and $y = -x + 24$. The solution of the equation $x = 7$ is the x-coordinate of the point of intersection of the lines $(7, 17)$.

So a linear equation in a word problem can have:

- **one solution**, when the lines have different gradients and intersect;
- **no solution**, when the lines are parallel ($k_1 = k_2$, $n_1 \ne n_2$), for example when catching up with equal speeds;
- **infinitely many solutions**, when the lines coincide. Then the two sides are only two ways of writing the same thing.

From the equations of motion we can express the time in general. For meeting, we take $t$ out of $v_1 t + v_2 t = d$ as a common factor: $t = \dfrac{d}{v_1 + v_2}$. For catching up, from $v_1 t = d + v_2 t$ we get $t = \dfrac{d}{v_1 - v_2}$. The formula shows that catching up requires $v_1 > v_2$. With $v_1 = v_2$ we would be dividing by zero.

A solution of the equation is not necessarily a solution of the problem. The number of tablets, days or people must be a natural number, and time and distance must be non-negative. If the equation gives $x = 4.5$ days for tablets that we take once a day, we must explain the answer or else conclude that the problem has no solution.

## Preveri se

? For the infusion we wrote $500 - 40x = 180$. What does the expression $40x$ mean in this problem?
- How many millilitres are left in the bag.
~ What is left is $500 - 40x$, which is equal to $180$. The expression $40x$ is the part that has flowed out.
+ How many millilitres flow out in $x$ hours.
- For how many hours the infusion has been running.
~ The number of hours is the unknown $x$ itself, not $40x$.
- How fast the infusion is dripping.
~ The rate is $40\,\mathrm{ml}$ per hour. In $40x$ the rate has already been multiplied by the time.
> In one hour $40\,\mathrm{ml}$ flows out, in $x$ hours $40x$ millilitres. We subtract this from the initial $500\,\mathrm{ml}$.

? Which order of steps in a word problem is correct?
- equation, unknown, solving, answer
~ You cannot write the equation before you know what the unknown means.
- unknown, solving, equation, check
~ We cannot solve anything until the equation is written.
+ unknown, expressing quantities with $x$, equation, solving, check in the text, answer
- unknown, equation, solving, answer
~ The check is missing. Without it you do not notice an incorrectly written equation.
> First we choose the unknown and express the quantities with it, and only then do we get the equation. After solving come the check in the text and the answer.

? Suppose that in Example 3 the ambulance left at the same time as the car, not $10$ minutes later. What happens to the time of the meeting?
- They would meet later, because the ambulance would cover a larger part of the distance.
~ The ambulance would indeed cover more, but that is exactly why they would meet sooner, not later.
- The time of the meeting would stay the same, because the speeds do not change.
~ The speeds really do not change. But if they met at the same time, the ambulance would travel $10$ minutes longer and cover $15\,\mathrm{km}$ more, and together they would cover more than $60\,\mathrm{km}$.
+ They would meet sooner, after $24$ minutes, because $60t + 90t = 60$ and $t = 0.4\,\mathrm{h}$.
- They would not meet, because they travel towards each other.
~ It is exactly because they travel towards each other that they meet. Only when catching up with equal speeds can they fail to meet.
> Without the delay $150t = 60$, $t = 0.4\,\mathrm{h} = 24\,\mathrm{min}$, which is less than $30$ minutes.

? There is $1000\,\mathrm{ml}$ of infusion in a bag, and $125\,\mathrm{ml}$ flows out every hour. After how many hours is $250\,\mathrm{ml}$ left in the bag?
- $8$ hours
~ This is how long it would take for the bag to empty completely ($1000 : 125$). But $250\,\mathrm{ml}$ should be left in it.
- $2$ hours
~ This is $250 : 125$. What is left is not the amount that has flowed out.
+ $6$ hours
- $10$ hours
~ What is left was added instead of subtracted: $(1000 + 250) : 125$.
> $1000 - 125x = 250$, $-125x = -750$, $x = 6$. Check: $1000 - 125 \cdot 6 = 250$.

? A courier with blood samples leaves the hospital at a speed of $40\,\mathrm{km/h}$. Half an hour later a car leaves after him at a speed of $60\,\mathrm{km/h}$. How long after its own departure does the car catch up with him?
- $0.2\,\mathrm{h}$
~ The speeds were added as for meeting. When catching up, the distance decreases only by the difference $60 - 40 = 20\,\mathrm{km/h}$.
- $0.5\,\mathrm{h}$
~ This is the delay, not the time of catching up.
+ $1\,\mathrm{h}$
- $1.5\,\mathrm{h}$
~ This is the courier's travel time, $t + 0.5$. The question is how long the car travels.
> The car travels for $t$ hours, the courier for $t + 0.5$ hours. They cover the same distance: $60t = 40(t + 0.5)$; $20t = 20$; $t = 1\,\mathrm{h}$. Both are then $60\,\mathrm{km}$ from the hospital.

:::simboli
x | unknown | | | write what it means and in which unit
s | distance travelled | s = v \cdot t | km
v | speed | | km/h
v_1, v_2 | speeds of the two vehicles | | km/h
t | travel time | | h
d | distance between the two places | | km | when catching up, the lead of the slower vehicle
:::
