---
izvirnik: bb5a4ed52dee
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

For this experiment at home you only need a bendy straw and a torch. In a dark room, straighten the straw and look through it towards the torch: you see a bright dot at the end. Now bend the straw. The dot disappears, even though the tube is still open at both ends.

This simple experiment also explains a great event. In August 2026 the Moon completely covered the Sun over northern Spain for just under two minutes, and evening turned into night in an instant. At the same time, people in Slovenia saw only that part of the Sun was missing. Astronomers had known years in advance where the eclipse would be total and where only partial. How? Because they know how light travels and where the Moon's shadow falls.

## Razlaga

Let us start with the difference between objects. The Sun, the stars, a candle flame, the glowing filament in a light bulb and a phone screen **emit** light themselves. We call such objects **light sources**. The Moon, the planets, a book or your hand do not shine by themselves. They only **reflect** the light of a light source in all directions; these are **illuminated objects**.

We see an object when light from it enters our eye. With a light source, the light goes straight from the source to the eye. With an illuminated object, it travels along the path light source → object → eye. So we see the Moon because the Sun shines on it and some of that light is reflected towards us.

:::premisli
The International Space Station (ISS) is an illuminated object. Why do we see it from the ground as a bright dot only in the evening or in the morning, but almost never in the middle of the night?
---
In the evening it is already dark where we are, but the station flies high up and the Sun still shines on it. In the middle of the night it too is in the Earth's shadow: no sunlight falls on it, so there is nothing that could be reflected into our eyes.
:::

**How light travels.** Look at three examples:

1. Through a straight straw you can see the torch, through a bent one you cannot.
2. When the Sun shines into a dusty room through a gap in the shutters, you see a bright beam. It is straight, without any bends.
3. Three pieces of card each have a small hole. The torch shines through all three onto the wall only when the holes lie on the same straight line. Move one card by a finger's width and the bright spot on the wall disappears.

The pattern is the same in all three: light does not turn corners. The rule is called the **rectilinear propagation of light**: in the same substance (in air, in water, in empty space) light travels in straight lines. We draw the path of light as a **ray**, a straight line with an arrow in the direction of travel.

**Shadow.** When you place an opaque object in the path of light, the light cannot go around it. Behind the object there is a region that light does not reach. This is the **shadow**. Its edge is set by the two rays that just pass the edges of the object.

A small torch shines on a screen that is $60\,\text{cm}$ away from it. Between them we place a piece of card $4\,\text{cm}$ high and move it:

| Card from the torch [cm] | Shadow on the screen [cm] | How many times larger |
|---|---|---|
| $15$ | $16$ | $4$ times |
| $20$ | $12$ | $3$ times |
| $30$ | $8$ | $2$ times |

Do you notice? The closer the card is to the torch, the larger the shadow. Look at the first row again: the screen is $4$ times as far from the torch as the card ($60 : 15 = 4$), and the shadow is $4$ times as large as the card. It is the same in every row. If we denote the height of the object by $h$, the height of the shadow by $H$, the distance from the light source to the object by $a$ and the distance from the light source to the screen by $b$:

$$\frac{H}{h} = \frac{b}{a}$$

The rule follows from the fact that light travels in straight lines: the two rays past the edges spread apart evenly, like the arms of the letter V.

:::premisli
We move the card to $40\,\text{cm}$ from the torch. First predict, without calculating, whether the shadow will be larger or smaller than $8\,\text{cm}$. Then calculate how large it will be.
---
Smaller: $6\,\text{cm}$. The screen is $\dfrac{60}{40} = 1.5$ times as far from the torch as the card, so the shadow is $1.5$ times as large as $4\,\text{cm}$.
:::

**Penumbra.** A small torch gives a shadow with a sharp edge. But the Sun is not a point, it is a large bright sphere. Each part of it is like a small torch that casts its own shadow, and these shadows only partly overlap. Behind the obstacle there is a region that no light from any part of the Sun reaches: that is the **shadow** (umbra). Around it is a band lit by only part of the Sun: this is the **penumbra**, darker than the surroundings but brighter than the full shadow. That is why the shadows of trees in sunlight have soft edges.

In the simulation below (“Light travels in straight lines: shadow and penumbra”), first drag the obstacle closer to the source and watch the shadow on the screen grow. Then choose two sources and find the grey band of the penumbra: only one of them shines there.

**Solar and lunar eclipses.** The Sun, the Moon and the Earth are sometimes on the same straight line.

```
Solar eclipse:  Sun ───→  Moon  ───→  Earth
                               shadow of the Moon
Lunar eclipse:  Sun ───→  Earth ───→  Moon
                               shadow of the Earth
```

In a **solar eclipse** the shadow of the Moon falls on the Earth. Anyone in its full shadow sees a total eclipse; anyone in the penumbra sees a partial eclipse. In a **lunar eclipse** the Moon enters the shadow of the Earth and goes dark.

## Rešeni primeri

### Example 1 (easier): what in the sky shines by itself

In a clear evening sky you notice the Sun just above the horizon, the Moon, the planet Venus, the star Sirius, a shooting star and the ISS. Which of these objects are light sources?

**Podatki:** the Sun, the Moon, Venus (a planet), Sirius (a star), a shooting star (a small stone that burns up in the atmosphere), the ISS (a space station)
**Iščemo:** which are light sources and which are illuminated objects

:::formula
A light source emits light itself; an illuminated object only reflects the light of a light source.
:::

**Rešitev:**

1. The Sun and Sirius are stars. Stars are hot and shine by themselves, so both are light sources.
2. A shooting star is a small stone that heats up so much in the atmosphere that it glows. While it is burning it emits light itself, so it is a light source.
3. The Moon, Venus and the ISS do not shine by themselves. We see them because the Sun shines on them and the light is reflected towards us.
4. Answer: the light sources are the Sun, Sirius and the shooting star; the Moon, Venus and the ISS are illuminated objects.

### Example 2: a model of the Moon's shadow

In a model of an eclipse, a small ball with a diameter of $6\,\text{cm}$ represents the Moon. It is $40\,\text{cm}$ away from a small bulb, and the screen is $120\,\text{cm}$ from the bulb. What is the diameter of the shadow on the screen?

**Podatki:** $h = 6\,\text{cm}$, $a = 40\,\text{cm}$, $b = 120\,\text{cm}$
**Iščemo:** the diameter of the shadow $H$

:::formula
$\dfrac{H}{h} = \dfrac{b}{a}$, so $H = h \cdot \dfrac{b}{a}$
:::

**Rešitev:**

1. How many times further from the bulb the screen is than the ball: $\dfrac{120}{40} = 3$.
2. We treat the ball as a flat disc parallel to the screen. The shadow is therefore $3$ times as large as the ball: $H = 6 \cdot 3 = 18$, that is $18\,\text{cm}$.
3. Answer: the shadow on the screen has a diameter of about $18\,\text{cm}$.

### Example 3 (harder): the height of a tower from its shadow

The Sun is shining on a level courtyard. A vertical stick $1.0\,\text{m}$ high casts a shadow $1.6\,\text{m}$ long. At the same moment the shadow of a bell tower is $24\,\text{m}$ long. How tall is the bell tower?

**Podatki:** height of the stick $h_\text{p} = 1.0\,\text{m}$, shadow of the stick $s_\text{p} = 1.6\,\text{m}$, shadow of the bell tower $s_\text{z} = 24\,\text{m}$
**Iščemo:** the height of the bell tower $h_\text{z}$

:::formula
The Sun's rays are parallel, so the ratio $\dfrac{\text{shadow}}{\text{height}}$ is the same for all objects: $h_\text{z} = \dfrac{s_\text{z}}{s_\text{p} : h_\text{p}}$
:::

**Rešitev:**

1. The Sun is so far away that the rays hitting the stick and the bell tower are practically parallel. Both objects therefore cast their shadows at the same angle.
2. The shadow of the stick is $\dfrac{1.6}{1.0} = 1.6$ times as long as the stick.
3. The same is true of the bell tower, so we get its height by dividing: $\dfrac{24}{1.6} = 15$, that is $15\,\text{m}$.
4. Check: $15\,\text{m} \cdot 1.6 = 24\,\text{m}$, which is the measured shadow.
5. Answer: the bell tower is $15\,\text{m}$ tall.

### Example 4: your turn

We place a small ball with a diameter of $5\,\text{cm}$ between a small bulb and a screen that is $100\,\text{cm}$ from the bulb. Where do we have to place it so that the shadow on the screen has a diameter of $20\,\text{cm}$?

**Podatki:** $h = 5\,\text{cm}$, $H = 20\,\text{cm}$, $b = 100\,\text{cm}$
**Iščemo:** the distance of the ball from the bulb $a$

:::formula
$\dfrac{H}{h} = \dfrac{b}{a}$, so $a = \dfrac{b}{H : h}$
:::

**Rešitev:**

1. The shadow should be $\dfrac{20}{5} = 4$ times as large as the ball.
2. So the screen must be $4$ times as far from the bulb as the ball.
3. Calculate the last step yourself, then check:

:::premisli
What is $a$?
---
$a = \dfrac{100\,\text{cm}}{4} = 25\,\text{cm}$. Check: $5\,\text{cm} \cdot \dfrac{100}{25} = 20\,\text{cm}$. (Here too the ball is treated as a flat disc parallel to the screen.)
:::

## Pogoste napake

- **The Moon shines by itself.** At night it is the brightest object in the sky, so it seems like a light source. But the Moon only reflects sunlight; without the Sun it would be dark.
- **Eyes send sight out towards an object.** Seeing is not something that goes out of the eye. Light has to come from a light source (or, after reflection, from an object) into the eye. In a completely dark room you see nothing, even with your eyes open.
- **Closer to the torch, smaller shadow.** It is exactly the opposite. When you move the obstacle closer to the light source, the two rays past its edges spread further apart and the shadow on the screen gets larger.
- **The phases of the Moon are the Earth's shadow.** Half of the Moon is always lit. The phases arise because from the Earth we see different amounts of this lit half. The Earth's shadow falls on the Moon only during a lunar eclipse, which is rare.

## Povzetek

- Light sources emit light themselves (the Sun, stars, a flame); illuminated objects only reflect it (the Moon, planets, the ISS).
- We see an object when its light enters the eye.
- In the same substance light travels in straight lines; we draw its path with rays.
- A shadow is the region behind an opaque object that light does not reach. For a small light source $\dfrac{H}{h} = \dfrac{b}{a}$: closer to the light source, larger shadow.
- A large source gives a full shadow and a penumbra around it. Solar eclipse: the Moon's shadow on the Earth. Lunar eclipse: the Moon in the Earth's shadow.

## Drugače: Korak za korakom s številkami

How to calculate the size of a shadow when the light source is small:

1. **Draw.** Light source, object and screen in one line; from the light source draw two rays past the top and bottom edges of the object to the screen.
2. **Write down the distances from the light source.** Example: object $a = 25\,\text{cm}$, screen $b = 75\,\text{cm}$, object height $h = 2\,\text{cm}$.
3. **How many times further away is the screen?** $\dfrac{75}{25} = 3$.
4. **Enlarge the object that many times.** $H = 2 \cdot 3 = 6$, so the shadow is $6\,\text{cm}$ high.
5. **Check that it makes sense.** The shadow cannot be smaller than the object, because the rays from the light source only spread apart. If you get a smaller one, you divided the wrong way round.

With the Sun it is different: the rays are parallel, so the shadow of an object on a screen right behind it is the same size as the object.

## Drugače: Kot zgodba

More than two thousand years ago, a scholar named Eratosthenes lived in the Egyptian city of Alexandria. He had heard that in the city of Syene, far to the south, the Sun shone right down to the bottom of a deep well at noon on a certain summer day. At that moment vertical sticks there cast no shadow at all.

At noon on the same day, Eratosthenes set up a vertical stick in Alexandria. This one did have a shadow, short but clear. How is that possible if the Sun is the same and its rays are parallel?

He reasoned like this: light travels in straight lines, and the rays reaching both cities are parallel. If the Earth were flat, the shadows in both cities would be the same. Since they are not, the ground must be curved. From the length of the shadow he calculated by how much, and from the distance between the cities he estimated the circumference of the Earth. He was off by less than a fifth.

One stick, its shadow and the rule that light travels in straight lines were enough for him to measure the planet.

## Preveri se

? A small torch shines on a screen $60\,\text{cm}$ away. In between we move a piece of card $3\,\text{cm}$ high. Which pair of measurements agrees with the experiment?
- card at $20\,\text{cm}$: shadow $6\,\text{cm}$; card at $30\,\text{cm}$: shadow $9\,\text{cm}$
~ Here the shadow grows as you move the card away from the torch. It is the other way round: closer to the torch, larger shadow.
- card at $20\,\text{cm}$: shadow $3\,\text{cm}$; card at $30\,\text{cm}$: shadow $3\,\text{cm}$
~ A shadow is not always the same size as the object. The two rays from a small torch spread apart, so the shadow on the screen is larger.
+ card at $20\,\text{cm}$: shadow $9\,\text{cm}$; card at $30\,\text{cm}$: shadow $6\,\text{cm}$
- card at $20\,\text{cm}$: shadow $1\,\text{cm}$; card at $30\,\text{cm}$: shadow $1.5\,\text{cm}$
~ Here the ratio is upside down ($\dfrac{a}{b}$ instead of $\dfrac{b}{a}$). The shadow cannot be smaller than the card.
> At $20\,\text{cm}$ the screen is $3$ times as far away, so the shadow is $3 \cdot 3\,\text{cm} = 9\,\text{cm}$. At $30\,\text{cm}$ it is $2$ times as far away, so the shadow is $6\,\text{cm}$.

? Why do we see the Moon at night?
- Because the Moon itself emits faint light.
~ The Moon is not a light source. It has no light of its own as the stars do.
- Because our eyes send sight out to the Moon.
~ Nothing goes out of the eyes. Seeing means that light enters the eye.
+ Because the Sun illuminates the Moon and some of the light is reflected from it into our eyes.
- Because the Moon reflects the light of street lamps.
~ Street lamps are far too faint and too far away to light up the Moon visibly. It is the Sun that illuminates the Moon.
> The Moon is an illuminated object: light travels along the path Sun → Moon → eye.

? In the afternoon the shadow of a one-metre stick is $1.2\,\text{m}$ long, and the shadow of a tree is a little less than $6\,\text{m}$. Approximately how tall is the tree?
- about $7\,\text{m}$
~ You get this if you multiply the length of the shadow by $1.2$. Here the shadows are longer than the objects, so the tree is shorter than its shadow.
- about $6\,\text{m}$
~ A shadow is not necessarily as long as the object. The stick tells us that here the shadow is longer.
+ about $5\,\text{m}$
- about $1\,\text{m}$
~ That is the height of the stick, not the tree. The tree has a much longer shadow, so it is taller.
> The shadow is $1.2$ times as long as the object, so the tree is about $\dfrac{6\,\text{m}}{1.2} = 5\,\text{m}$ tall (a little less).

? A piece of card $4\,\text{cm}$ high casts a shadow $16\,\text{cm}$ high on a screen that is $80\,\text{cm}$ from a small torch. How far from the torch is the card?
- $320\,\text{cm}$
~ You multiplied the distance by $4$ instead of dividing. The card would then be behind the screen, which is not possible.
+ $20\,\text{cm}$
- $5\,\text{cm}$
~ That is $\dfrac{80}{16}$: you divided the distance by the size of the shadow. You have to divide by how many times larger the shadow is, which is $4$.
- $64\,\text{cm}$
~ You subtracted the size of the shadow from the distance. Distance and size are not the same quantity here, so you must not subtract them.
> The shadow is $\dfrac{16}{4} = 4$ times as large, so the screen is $4$ times as far away as the card: $a = \dfrac{80\,\text{cm}}{4} = 20\,\text{cm}$.

? In August 2026 people in northern Spain saw a total solar eclipse, while in Slovenia the Moon covered only part of the Sun. Why?
- Because Slovenia was in the Moon's full shadow and Spain was in the penumbra.
~ The other way round: anyone in the full shadow sees no part of the Sun, so they see a total eclipse.
+ Because Slovenia lay in the Moon's penumbra, which is lit by only part of the Sun.
- Because at that time the Earth's shadow fell on the Moon.
~ That is a lunar eclipse, when the Earth is between the Sun and the Moon. In a solar eclipse the Moon is between the Sun and the Earth.
- Because in Slovenia the Sun's light bent around the Moon.
~ In air and in space light travels in straight lines; it does not bend around the Moon.
> The Moon's shadow on the Earth is a narrow strip. Anyone in it sees a total eclipse; in the wider penumbra around it you see only a partial eclipse.

:::simboli
H | height of the shadow | H = h \cdot \dfrac{b}{a} | cm | in the problem also the diameter of the shadow
h | height of the object | | cm
a | distance from light source to object | | cm
b | distance from light source to screen | | cm
h_{\text{z}} | height of the bell tower | h_\text{z} = \dfrac{s_\text{z}}{s_\text{p} : h_\text{p}} | m
s_{\text{z}} | length of the bell tower's shadow | | m
s_{\text{p}} | length of the stick's shadow | | m
h_{\text{p}} | height of the stick | | m
:::
