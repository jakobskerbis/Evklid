---
izvirnik: 2b312e8e3cdd
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Scene one: a guitarist is buying new strings. The website says that the vibrating part of the string is $650\,\text{mm}$ long. The shop assistant measures it and says: “$65\,\text{cm}$.” Has someone made a mistake?

Scene two: your favourite song lasts $210$ seconds, but the player on your phone shows $3{:}30$.

At first sight the two scenes have nothing in common. In one we measure length, in the other time. But they hide the same idea: **the same quantity is written with two different units.** There is only one string, and the song is just as long in both cases. Only the number and the unit next to it have changed. With a larger unit (centimetre, minute) the number is smaller, with a smaller unit (millimetre, second) it is larger.

Going from one unit to another is called **converting units**. You need it whenever data come in different units: when you put together a playlist for a party, check whether a speaker cable will be long enough, or measure out water into glasses.

## Razlaga

**The ladder of units of length.** Imagine a staircase. At the top is the largest unit, and each step down is a smaller unit. Next to the arrow it says how many pieces you cut one unit into when you step down:

```
km
  ↓ ·1000
m
  ↓ ·10
dm
  ↓ ·10
cm
  ↓ ·10
mm
```

You cut one metre into $10$ decimetres and one decimetre into $10$ centimetres. On every step down there are more pieces, but each piece is smaller.

You can write the string from scene one in three ways:

| | in $\text{m}$ | in $\text{cm}$ | in $\text{mm}$ |
|---|---|---|---|
| string | $0.65$ | $65$ | $650$ |

All three describe the same string. As you go to the right in the table (to a smaller unit), the number grows.

:::premisli
From $\text{m}$ to $\text{mm}$ there are three steps, each with the factor $10$. Predict: by what number do you multiply metres to get millimetres?
---
By $1000$, because $10 \cdot 10 \cdot 10 = 1000$. So $0.65\,\text{m} = 650\,\text{mm}$. You multiply the factors of the steps together; if you added them ($10 + 10 + 10 = 30$), you would get a wrong result.
:::

**Mass and volume.** For mass and for the volume of liquids the steps are similar, only the factors between them are larger in places:

| mass: step down | factor |
|---|---|
| $\text{t} \to \text{kg}$ | $1000$ |
| $\text{kg} \to \text{dag}$ | $100$ |
| $\text{dag} \to \text{g}$ | $10$ |

| volume: step down | factor |
|---|---|
| $\text{hl} \to \text{l}$ | $100$ |
| $\text{l} \to \text{dl}$ | $10$ |
| $\text{dl} \to \text{cl}$ | $10$ |
| $\text{cl} \to \text{ml}$ | $10$ |

From the tables you can read that $1\,\text{kg} = 100\,\text{dag} = 1000\,\text{g}$ and $1\,\text{l} = 10\,\text{dl} = 1000\,\text{ml}$. So a decagram is $10$ grams, and a kilogram is $100$ decagrams. A litre is the same as a cubic decimetre ($1\,\text{l} = 1\,\text{dm}^3$), and a millilitre is the same as a cubic centimetre ($1\,\text{ml} = 1\,\text{cm}^3$).

**Time has different steps.**

```
day
  ↓ ·24
h
  ↓ ·60
min
  ↓ ·60
s
```

Think of a clock face: the minute hand goes round $60$ divisions before one hour has passed. Half an hour is $30$ minutes, a quarter of an hour is $15$ minutes. So with time we do not count in tens, as we do with metres and grams.

:::premisli
A song lasts $1.5$ minutes. Is that $1\,\text{min}\,50\,\text{s}$? Why?
---
No. $1.5$ minutes is one minute and another half a minute. A minute has $60$ seconds, not $100$, so half a minute is $30\,\text{s}$. Therefore $1.5\,\text{min} = 1\,\text{min}\,30\,\text{s} = 90\,\text{s}$.
:::

In the simulation below choose the quantity time and the value $1.5$, and convert from $\text{h}$ to $\text{min}$. Observe that you get $90\,\text{min}$ and not $150$. Then change the quantity to length and convert $0.65\,\text{m}$ to $\text{mm}$; count the steps that light up in colour.

**The rule in short.** Only now let us write down what the ladder shows:

- **down**, to a smaller unit: you **multiply** the number by the factors of the steps, so it is larger;
- **up**, to a larger unit: you **divide** the number by the factors of the steps, so it is smaller.

For length, mass and volume the factors are $10$, $100$ or $1000$. In that case only the decimal point moves: by one, two or three places. For time the factors are $60$ and $24$, so you really do have to multiply or divide.

After every calculation ask yourself whether the result makes sense: smaller unit, larger number.

## Rešeni primeri

### Example 1: the length of a string

The vibrating part of a guitar string is $65\,\text{cm}$ long. How much is this in metres, and how much in millimetres?

**Podatki:** length of the string $l = 65\,\text{cm}$
**Iščemo:** the length $l$ in $\text{m}$ and in $\text{mm}$

:::formula
Going up we divide, going down we multiply: $1\,\text{m} = 100\,\text{cm}$, $1\,\text{cm} = 10\,\text{mm}$.
:::

**Rešitev:**

1. From $\text{cm}$ to $\text{m}$ we go two steps up, to a larger unit, so we divide by $100$: $65 : 100 = 0.65$. The decimal point moves two places to the left.
2. From $\text{cm}$ to $\text{mm}$ we go one step down, so we multiply by $10$: $65 \cdot 10 = 650$.
3. We check that it makes sense: the largest unit ($\text{m}$) has the smallest number. ✓
4. Answer: the string is $0.65\,\text{m}$ long, or $650\,\text{mm}$.

### Example 2: the mass of a guitar

An acoustic guitar has a mass of $2.4\,\text{kg}$. Write it in decagrams and in grams.

**Podatki:** mass of the guitar $m = 2.4\,\text{kg}$
**Iščemo:** the mass $m$ in $\text{dag}$ and in $\text{g}$

:::formula
$1\,\text{kg} = 100\,\text{dag} = 1000\,\text{g}$
:::

**Rešitev:**

1. From $\text{kg}$ to $\text{dag}$ we go down with the factor $100$, so we multiply: $2.4 \cdot 100 = 240$. The decimal point moves two places to the right; we fill the empty place with a zero.
2. From $\text{kg}$ to $\text{g}$ the factor is $100 \cdot 10 = 1000$: $2.4 \cdot 1000 = 2400$.
3. Answer: the guitar has a mass of $240\,\text{dag}$, or $2400\,\text{g}$.

### Example 3: how many songs for a concert

A school band has $1\,\text{h}\,45\,\text{min}$ available for a concert. Each song, including a short break, lasts $3\,\text{min}\,30\,\text{s}$. How many songs can it play?

**Podatki:** time of the concert $1\,\text{h}\,45\,\text{min}$, one song $3\,\text{min}\,30\,\text{s}$
**Iščemo:** the number of songs $n$

:::formula
Both times in the same unit (seconds), then $n = t_{\text{concert}} : t_{\text{song}}$.
:::

**Rešitev:**

1. The concert in minutes: $1\,\text{h} = 60\,\text{min}$, so $60 + 45 = 105$ minutes.
2. The concert in seconds: a minute has $60\,\text{s}$, so $105 \cdot 60 = 6300$ seconds.
3. A song in seconds: $3 \cdot 60 + 30 = 210$ seconds.
4. The times are in the same unit, so we divide them: $6300 : 210 = 30$.
5. We check: $30$ songs of $3.5$ minutes each is $30 \cdot 3.5 = 105$ minutes. ✓
6. Answer: the band can play $30$ songs.

### Example 4: your turn

To make musical glasses, you pour $150\,\text{ml}$ of water into each of $8$ glasses. How many litres of water do you use?

**Podatki:** $8$ glasses, with $150\,\text{ml}$ of water in each
**Iščemo:** the total volume $V$ in litres

:::formula
$V = 8 \cdot 150\,\text{ml}$, then $1\,\text{l} = 1000\,\text{ml}$.
:::

**Rešitev:**

1. In total: $8 \cdot 150 = 1200$, so $1200\,\text{ml}$.
2. From $\text{ml}$ to $\text{l}$ we go up, to a larger unit, so we will divide by $1000$.
3. Calculate it yourself, then check:

:::premisli
First predict: will the number of litres be larger or smaller than $1200$, and why? Then calculate how many litres $1200\,\text{ml}$ is.
---
$1200 : 1000 = 1.2$, so you use $1.2\,\text{l}$ of water. The decimal point moves three places to the left. The number is smaller than $1200$ because a litre is a larger unit than a millilitre.
:::

## Pogoste napake

- **Multiplying instead of dividing.** A pupil writes $65\,\text{cm}$ as $6500\,\text{m}$, because “for metres and centimetres the factor is $100$”. The string would be several kilometres long. The factor is right, but the direction is not. Correction: first ask yourself whether you are going to a larger unit (the number will be smaller, you divide) or to a smaller one (the number will be larger, you multiply).
- **The wrong factor over several steps.** Between $\text{m}$ and $\text{mm}$ a pupil takes $100$, having remembered $1\,\text{m} = 100\,\text{cm}$. To millimetres there are three steps of $10$, which gives $1000$.
- **The decagram with the factor $10$.** Since $1\,\text{dag} = 10\,\text{g}$, a pupil thinks that $2.4\,\text{kg} = 24\,\text{dag}$. But from the table you can read that the step $\text{kg} \to \text{dag}$ has the factor $100$ ($1\,\text{kg} = 1000\,\text{g}$, and one decagram is $10\,\text{g}$), so $2.4\,\text{kg} = 240\,\text{dag}$.
- **Time as a decimal number.** A pupil writes $1\,\text{h}\,30\,\text{min}$ as $1.30\,\text{h}$, and $3\,\text{min}\,45\,\text{s}$ as $345\,\text{s}$. An hour has $60$ minutes and a minute has $60$ seconds, not $100$. Correct: $1\,\text{h}\,30\,\text{min} = 1.5\,\text{h}$ and $3 \cdot 60 + 45 = 225$ seconds.
- **Adding different units.** A pupil writes $2\,\text{m} + 50\,\text{cm}$ as $52$. You cannot simply add metres and centimetres. First put both quantities in the same unit: $200\,\text{cm} + 50\,\text{cm} = 250\,\text{cm}$.

## Povzetek

- Converting changes the notation (the number and the unit), the quantity stays the same.
- To a smaller unit we **multiply**, to a larger one we **divide**. A smaller unit means a larger number.
- Length: $1\,\text{km} = 1000\,\text{m}$, $1\,\text{m} = 10\,\text{dm} = 100\,\text{cm} = 1000\,\text{mm}$.
- Mass: $1\,\text{t} = 1000\,\text{kg}$, $1\,\text{kg} = 100\,\text{dag} = 1000\,\text{g}$.
- Volume: $1\,\text{hl} = 100\,\text{l}$, $1\,\text{l} = 10\,\text{dl} = 1000\,\text{ml}$; $1\,\text{l} = 1\,\text{dm}^3$.
- Time: $1\,\text{day} = 24\,\text{h}$, $1\,\text{h} = 60\,\text{min}$, $1\,\text{min} = 60\,\text{s}$. Here moving the decimal point does not help: $1.5\,\text{h} = 90\,\text{min}$.
- Before you calculate with quantities, write them in the same unit.

## Drugače: Z analogijo

Think of notes in music. A semibreve lasts as long as two minims, a minim as long as two crotchets, a crotchet as long as two quavers.

You can fill a bar that lasts one semibreve with $4$ crotchets or with $8$ quavers. Shorter notes mean more notes, but the bar is still just as long.

It is exactly the same with units. A smaller unit is like a shorter note: you need more of them to fill the same quantity. The only difference is in the factor. For notes the factor between neighbouring values is $2$, for length it is $10$, for time $60$.

One more comparison: $1\,\text{€}$ is $100$ cents. If you write a price in cents, the number is a hundred times larger, but there is no more money.

## Drugače: Iz vsakdanjega življenja

**The kitchen.** A recipe needs $0.5\,\text{kg}$ of flour, but the scales show grams. Since $1\,\text{kg} = 1000\,\text{g}$, we have $0.5\,\text{kg} = 500\,\text{g}$, half of a thousand grams.

**A drink.** There is $1.5\,\text{l}$ of juice in a bottle. Since $1\,\text{l} = 10\,\text{dl}$, it contains $15\,\text{dl}$. When you pour a glass of $2\,\text{dl}$, $13\,\text{dl}$ is left.

**The way to school.** It is $1.2\,\text{km}$ to school. Since $1\,\text{km} = 1000\,\text{m}$, this is $1200\,\text{m}$, exactly three laps of a $400\,\text{m}$ athletics track.

**A match.** A football match without the break lasts $90$ minutes. Since $90\,\text{min} = 60\,\text{min} + 30\,\text{min} = 1\,\text{h}\,30\,\text{min}$, a match that starts at $16{:}00$ would end at $17{:}30$ without the break.

## Preveri se

? In one shop a speaker cable is $1.5\,\text{m}$ long, in another $150\,\text{cm}$. What is true?
- The cable with $150\,\text{cm}$ is longer, because the number is larger.
~ You can compare the numbers only when the unit is the same. Convert: $1.5\,\text{m} = 150\,\text{cm}$.
- The cable with $1.5\,\text{m}$ is longer, because a metre is a larger unit.
~ For the same length, a larger unit means a smaller number. Convert and compare.
+ The cables are equally long.
- We cannot compare them, because the units are different.
~ We can, once we write them in the same unit. That is exactly why we convert.
> $1.5\,\text{m} = 1.5 \cdot 100\,\text{cm} = 150\,\text{cm}$. Converting changes the notation, but the length stays the same.

? Put the recordings in order from the shortest to the longest: A lasts $200\,\text{s}$, B $3\,\text{min}\,10\,\text{s}$, C $3.5\,\text{min}$.
- A, B, C
~ This is what you get if you convert minutes as if they had $100$ seconds ($310\,\text{s}$ and $350\,\text{s}$). A minute has $60\,\text{s}$.
+ B, A, C
- C, B, A
~ $3.5$ is the smallest number, but it is in minutes, which are a larger unit. First write everything in seconds.
> B: $3 \cdot 60 + 10 = 190\,\text{s}$, A: $200\,\text{s}$, C: $3.5 \cdot 60 = 210\,\text{s}$. So B, A, C.

? What happens to the number if you write the length of a string in millimetres instead of metres?
- It becomes $1000$ times smaller.
~ A millimetre is a smaller unit, so you need more of them. The number increases.
- It becomes $100$ times larger.
~ This is true for centimetres. To millimetres there are three steps of $10$, so $1000$.
+ It becomes $1000$ times larger.
- It stays the same, because the string is the same.
~ The string stays the same, but the number changes because the unit has changed.
> $1\,\text{m} = 1000\,\text{mm}$, so the number of millimetres is $1000$ times larger than the number of metres, for example $0.65\,\text{m} = 650\,\text{mm}$.

? A drummer is carrying a drum with a mass of $3.2\,\text{kg}$. How many decagrams is that?
- $32\,\text{dag}$
~ You multiplied by $10$, because $1\,\text{dag} = 10\,\text{g}$. But between $\text{kg}$ and $\text{dag}$ the factor is $100$.
+ $320\,\text{dag}$
- $3200\,\text{dag}$
~ This is the number of grams. A decagram is ten times larger than a gram, so there are fewer decagrams.
- $0.032\,\text{dag}$
~ You divided, although you are going to a smaller unit. To a smaller unit we multiply.
> $1\,\text{kg} = 100\,\text{dag}$, so $3.2 \cdot 100 = 320$; the drum has a mass of $320\,\text{dag}$.

? An album lasts $2700\,\text{s}$. How many minutes is that?
- $27\,\text{min}$
~ You divided by $100$. A minute has $60$ seconds.
- $2.7\,\text{min}$
~ You divided by $1000$, as for metres. For time the factor is $60$.
+ $45\,\text{min}$
- $162\,000\,\text{min}$
~ You multiplied by $60$. From seconds to minutes we go to a larger unit, so we divide.
> From $\text{s}$ to $\text{min}$ we go up, so we divide by $60$: $2700 : 60 = 45$. The album lasts $45$ minutes.

:::simboli
n | number of songs | n = t_{\text{concert}} : t_{\text{song}} | – | a whole number; the time left over is not enough for a song
t_{\text{concert}} | time of the concert | | s | we first convert both times to seconds
t_{\text{song}} | length of one song with a break | | s
V | total volume | V = 8 \cdot 150\,\text{ml} | l | 1 l = 1000 ml
:::
