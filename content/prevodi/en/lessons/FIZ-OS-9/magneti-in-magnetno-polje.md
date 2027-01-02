---
izvirnik: c309f6e63461
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First picture: a postcard from the seaside hangs on the fridge door. A small magnet holds it up, even though there is paper between the magnet and the metal.

Second picture: on a mountain hike you place a compass on the map. There is no magnet nearby, yet the needle still turns and settles pointing north.

At first sight these are two completely different things. In fact the same thing happens in both: a magnet acts on another body without touching it. Around every magnet there is something you cannot see, but you can measure it. And the Earth itself is a huge magnet. Once you understand this, you can read a compass, find your way in the mountains or in an unfamiliar town, and understand why a compass sometimes points the wrong way.

## Razlaga

**Two poles.** Take a bar magnet and hang it on a thread so that it can turn freely. It always settles with one end pointing north. We call this end the **north pole** of the magnet, and the other the **south pole**. On school magnets the north pole is often painted red and marked with the letter N (*north*), and the south pole with S (*south*). The poles are at the ends, and that is where the magnet attracts most strongly.

When you bring two magnets close together, one of two things happens:

| You bring together | What happens |
|---|---|
| north and north | they repel |
| south and south | they repel |
| north and south | they attract |

In short: **like poles repel, unlike poles attract.** It is similar with electric charges, but the poles of a magnet are not charges. If you cut a bar magnet in two, you do not get a separate north pole and south pole. Each piece again has both poles.

**What a magnet attracts.** A magnet attracts iron, steel, nickel and cobalt. We call such substances **ferromagnetic materials**. It does not attract aluminium, copper, wood, plastic or paper. Paper does not stop it from working either: the force acts through it, which is why the postcard stays on the fridge.

**A picture of the field.** Place a sheet of paper over a bar magnet and sprinkle iron filings on it. When you tap the paper gently, the filings arrange themselves into lines. A description of the picture:

- the lines leave the north pole, curve in arcs around the magnet and enter the south pole;
- near both poles the lines are very dense, near the middle of the magnet and far away they are sparse;
- no two lines cross.

The space around a magnet in which the magnet exerts a force on iron or on another magnet is called a **magnetic field**. The lines shown by the filings are **magnetic field lines**. Where the field lines are denser, the field is stronger. By convention, outside the magnet the field lines point from the north pole to the south pole.

**The compass.** A compass needle is a small, light magnet that can turn. In a magnetic field it lines up along a field line. Its north end points in the direction of the field line. So with a compass you can “draw” the field: you move it around the magnet and note where the needle points.

In the simulation below (“Magnetic field and compass”), slowly move the compass from the north pole of the magnet around its side to the south pole. Watch how the needle keeps turning along the field lines and where it turns fastest.

:::premisli
You place a compass right next to the south pole of a bar magnet. Which way does the north end of the needle point? Predict, then justify.
---
Towards the south pole of the magnet, that is, into the magnet. Unlike poles attract, so the north end of the needle turns towards the south pole. The field lines also enter the magnet there.
:::

**The Earth is a magnet.** A compass points north even in the middle of a meadow, so there must be a magnetic field there. The Earth creates it. Imagine that there is a large bar magnet inside the Earth, slightly tilted relative to the axis of rotation.

The north end of the needle points north. But only an unlike pole, that is, a south pole, can pull it towards itself. So near the geographic North Pole there is in fact the Earth's **south magnetic pole**, and near the geographic South Pole its north magnetic pole. The Earth's field lines run from the southern hemisphere to the northern.

**Magnetic north and geographic north are not the same point.** The magnetic pole lies several hundred kilometres from the geographic pole and moves every year. That is why a compass needle does not point exactly towards geographic north, towards which the map is oriented. The angle between these two directions is called the **magnetic declination**, symbol $\delta$. In Slovenia it is currently about $5^\circ$ east. The exact value is printed on the edge of a hiking map.

**Direction as a number.** In the mountains we often give a direction as an angle from north, measured clockwise. This angle is the **azimuth**:

| Direction | Azimuth |
|---|---|
| north | $0^\circ$ |
| east | $90^\circ$ |
| south | $180^\circ$ |
| west | $270^\circ$ |

On a map you measure the azimuth $\alpha_\mathrm{z}$ from geographic north. A compass measures the azimuth $\alpha_\mathrm{k}$ from the direction of the needle. The needle is turned by $\delta$ towards the east, that is, clockwise. So the angle from the needle to the destination is smaller by $\delta$ (if the difference is negative, add $360^\circ$):

$$\alpha_\mathrm{k} = \alpha_\mathrm{z} - \delta$$

:::premisli
Where would the needle of an ordinary compass point if you stood exactly on the Earth's magnetic pole in the north? Think about how the field lines run there.
---
Nowhere in particular. There the field lines enter the Earth almost vertically. A needle that turns only horizontally has no horizontal direction in which the field could turn it, so it comes to rest anywhere.
:::

## Rešeni primeri

### Example 1: the azimuth to a mountain hut

On the map you see that a mountain hut lies exactly south-east of you. What azimuth do you set on the compass? Neglect the declination.

**Podatki:** direction south-east (halfway between east and south), east $= 90^\circ$, south $= 180^\circ$, declination neglected
**Iščemo:** the azimuth $\alpha$

:::formula
An intermediate direction lies halfway between its neighbours: $\alpha = \dfrac{\alpha_1 + \alpha_2}{2}$ (between west and north we count north as $360^\circ$, e.g. north-west $= \dfrac{270^\circ + 360^\circ}{2} = 315^\circ$)
:::

**Rešitev:**

1. South-east is exactly between east and south, so we take the average of the angles.
2. $\alpha = \dfrac{90 + 180}{2} = 135$, so $135^\circ$.
3. Answer: you set an azimuth of $135^\circ$ on the compass.

### Example 2: a magnet cut up

A bar magnet has its north pole at the left end. You cut it into three equal pieces and leave them in the same line. How many poles do the pieces have altogether? Which pole is at the left end of the middle piece? Do the pieces attract each other at the first cut?

**Podatki:** north pole at the left end, $n = 3$ pieces, the pieces stay in the same line
**Iščemo:** the number of poles $p$, the pole at the left end of the middle piece, whether the pieces attract

:::formula
Each piece has two poles: $p = 2 \cdot n$. Unlike poles attract.
:::

**Rešitev:**

1. Each piece is a complete magnet with two poles: $p = 2 \cdot 3 = 6$.
2. The pieces face the same way as before, so each piece has its north pole on the left and its south pole on the right.
3. The left end of the middle piece is therefore a north pole.
4. At the first cut, the south pole of the left piece meets the north pole of the middle one. The poles are unlike, so the pieces attract each other.
5. Answer: there are $6$ poles altogether; the left end of the middle piece is a north pole; the pieces attract each other at the cut.

### Example 3: a hike with a compass in fog

You measure on the map that the summit lies in the direction with azimuth $62^\circ$ from you. The edge of the map says: magnetic declination $5^\circ$ east. Fog has come in and you can no longer see the summit. What azimuth do you set on the compass?

**Podatki:** $\alpha_\mathrm{z} = 62^\circ$ (from the map), $\delta = 5^\circ$ east
**Iščemo:** the azimuth on the compass $\alpha_\mathrm{k}$

:::formula
$\alpha_\mathrm{k} = \alpha_\mathrm{z} - \delta$
:::

**Rešitev:**

1. The needle points $5^\circ$ further east than geographic north, so the direction to the summit is $5^\circ$ less away from the needle.
2. $\alpha_\mathrm{k} = 62 - 5 = 57$, so $57^\circ$.
3. Check that it makes sense: the difference is small, but over a distance of $2\,\mathrm{km}$ it would already carry you about $175\,\mathrm{m}$ off course.
4. Answer: you set $57^\circ$ on the compass.

### Example 4: your turn

On a hike you walk with a compass in the direction with azimuth $200^\circ$, the declination is $5^\circ$ east. At home you want to draw the route on a map. What azimuth do you measure on the map?

**Podatki:** $\alpha_\mathrm{k} = 200^\circ$, $\delta = 5^\circ$ east
**Iščemo:** the azimuth on the map $\alpha_\mathrm{z}$

:::formula
$\alpha_\mathrm{k} = \alpha_\mathrm{z} - \delta$, rearranged $\alpha_\mathrm{z} = \alpha_\mathrm{k} + \delta$
:::

**Rešitev:**

1. The unknown is the angle on the map, so we add the declination.
2. Calculate it yourself, then check:

:::premisli
What is $\alpha_\mathrm{z}$?
---
$\alpha_\mathrm{z} = 200^\circ + 5^\circ = 205^\circ$. On the map, the angle from geographic north is larger than on the compass by the declination.
:::

## Pogoste napake

- **“A magnet attracts all metals.”** A student thinks it will pick up an aluminium can too. But it attracts only ferromagnetic materials: iron, steel, nickel, cobalt. Before you predict, ask yourself what the object is made of.
- **“The north magnetic pole is in the north.”** The name seems logical. But the north end of the needle turns towards an unlike pole. So beneath the Arctic lies the Earth's south magnetic pole.
- **“When I cut a magnet, I separate the poles.”** You expect a stand-alone north part and a stand-alone south part. In fact each piece again has both poles, no matter how many times you cut.
- **“A compass points exactly to geographic north.”** It points towards the magnetic pole, which is somewhere else. On longer routes take into account the declination $\delta$, which is given on the edge of the map.
- **“A compass works the same everywhere.”** Near an iron fence, a car or a magnet in your bag, the needle points the wrong way, because their field dominates there. Keep a compass away from iron.

## Povzetek

- A magnet has a north and a south pole; like poles repel, unlike poles attract. A magnet that has been cut again has both poles.
- A magnet attracts ferromagnetic materials (iron, steel, nickel, cobalt), but not other metals.
- Around a magnet there is a magnetic field; we represent it with field lines, which outside the magnet point from the north pole to the south pole. Denser field lines mean a stronger field.
- A compass needle is a small magnet that lines up along the field lines.
- The Earth is a large magnet; its south magnetic pole is near the geographic North Pole.
- The magnetic declination $\delta$ is the angle between the direction of the needle and geographic north (in Slovenia about $5^\circ$ east): $\alpha_\mathrm{k} = \alpha_\mathrm{z} - \delta$ (if the difference is negative, add $360^\circ$).

## Drugače: Z analogijo

Think of a weather map on which arrows show the wind. Each arrow tells you which way it blows, and denser arrows mean a stronger wind. Magnetic field lines are such a map for a magnetic field.

A compass needle is like a weathervane on a roof. The weathervane turns by itself into the direction of the wind, and the needle turns by itself along the field line. You see neither the wind nor the field, but you do see how the weathervane and the needle line up.

The analogy has a limit: wind is the movement of air, whereas in a magnetic field nothing moves. Field lines are only a drawing that shows the direction and strength of the force.

## Drugače: Iz vsakdanjega življenja

- **Fridge:** the door is made of steel, so a magnet sticks to it. The door seal also has a magnetic strip inside that pulls the door against the body of the fridge.
- **Coins:** the $1$, $2$ and $5$ cent coins are made of steel coated with copper. A magnet picks them up, even though they look like copper.
- **Aircraft and ships:** besides modern instruments they still carry a magnetic compass, which works even without electricity.
- **Migratory birds:** some sense the Earth's magnetic field and use it to help them find their way.
- **Phone:** the compass app uses a tiny magnetic field sensor. If the phone is near a magnet in its case, it points the wrong way.

## Preveri se

? An orienteering map says: “Keep the compass away from iron objects.” What is a compass needle?
- A pointer driven by a spring that points north.
~ There is no spring in a compass. The needle turns by itself because a magnetic field acts on it.
+ A small magnet that can turn and lines up along the magnetic field lines.
- A piece of iron attracted by the Earth's core.
~ The Earth would attract ordinary iron without any particular direction. The needle turns because it has poles, so it is a magnet.
> The needle is a magnet. Iron nearby changes the field, so the compass must be kept away from it.

? Order the points near a bar magnet from the strongest to the weakest field: A right next to the north pole, B right next to the middle of the magnet, C $30\,\mathrm{cm}$ from the magnet.
- B, A, C
~ The middle of the magnet seems “the most magnetic”, but the field lines are sparse there. They are densest near the poles.
- C, B, A
~ The field weakens with distance, it does not grow. Far away the field lines are sparsest.
+ A, B, C
> Near a pole the field lines are densest, near the middle they are sparser, and far away there is almost no field.

? A compass lies on a table and points north. From the east side you bring the north pole of a magnet close to it. What happens?
- The north end of the needle turns towards the magnet.
~ The north end of the needle and the north pole of the magnet are like poles, so they repel.
+ The south end of the needle turns towards the magnet, the north end away from it.
- Nothing, because the needle always points to the Earth's north.
~ Close to the magnet, its field is stronger than the Earth's, so it dominates.
> Like poles repel, unlike poles attract: the south end of the needle turns towards the north pole of the magnet.

? You cut a bar magnet into $4$ pieces. How many magnetic poles do the pieces have altogether?
- $2$
~ The idea that cutting merely shares the poles out among the pieces is wrong: each piece gets both poles.
- $4$
~ You get this if you think each piece has only one pole. Each piece is a complete magnet with two poles.
+ $8$
> Each piece has a north and a south pole: $p = 2 \cdot 4 = 8$.

? On a map you measure an azimuth of $120^\circ$, the declination is $5^\circ$ east. What azimuth do you set on the compass?
- $125^\circ$
~ You added the declination. The needle is turned towards the east, so the angle from the needle is smaller: $\alpha_\mathrm{k} = \alpha_\mathrm{z} - \delta$.
+ $115^\circ$
- $120^\circ$
~ That would be right if the compass pointed exactly to geographic north. It points towards the magnetic pole.
> $\alpha_\mathrm{k} = 120^\circ - 5^\circ = 115^\circ$.

:::simboli
\alpha_\mathrm{k} | azimuth on the compass (from the direction of the needle) | \alpha_\mathrm{k} = \alpha_\mathrm{z} - \delta | ^\circ
\alpha_\mathrm{z} | azimuth on the map (from geographic north) | \alpha_\mathrm{z} = \alpha_\mathrm{k} + \delta | ^\circ
\delta | magnetic declination | | ^\circ | positive when it is towards the east
\alpha | azimuth of the intermediate direction | \alpha = \frac{\alpha_1 + \alpha_2}{2} | ^\circ
\alpha_1, \alpha_2 | azimuths of the neighbouring directions | | ^\circ
p | number of poles | p = 2 \cdot n | –
n | number of pieces of the magnet | | –
:::
