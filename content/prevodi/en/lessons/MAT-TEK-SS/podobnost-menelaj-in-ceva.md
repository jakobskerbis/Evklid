---
izvirnik: f85882c210ee
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First scene: Luka is planning a bike trip between the villages $A$, $B$ and $C$, which are connected by three straight roads. A new straight motorway runs across the landscape. It crosses the road $AB$, the road $CA$ and also the extension of the road $BC$. That piece of the map is cut off, but Luka would like to know where the motorway crosses the extension.

Second scene: from each village a straight forest path leads to the opposite road, and all three paths meet at the same hut. Ema knows where two of the paths reach the road. Where does the third one end?

The scenes look different: in the first there is one line, in the second three lines that meet. But the solution is the same in both. Each point divides its side in some ratio, and the product of the three ratios is $1$. Because the scale of a map does not change ratios, you can measure everything on paper.

## Razlaga

**A map is similar to the landscape.** At the scale $1 : 25\,000$ every distance in reality is $25\,000$ times as long as on paper, but the angles stay the same. Two such figures are **similar**, and the number $k = 25\,000$ is the **scale factor**. The ratio of two distances is the same on the map and in reality. The area, however, increases $k^2$ times, because both directions are stretched.

For ratios on the sides of a triangle we need two tools:

- **A parallel line.** A line parallel to a side of a triangle cuts off a smaller triangle that is similar to the original one. From the similarity we get equal ratios.
- **A common height.** Two triangles with the same height have areas in the same ratio as their bases.

**Ceva's theorem in a picture.** In the drawing below, three line segments are drawn from the vertices of the triangle $ABC$ to the opposite sides: $AD$, $BE$ and $CF$. A line segment from a vertex to a point on the opposite side is called a **cevian**. These three meet at the same point $P$; lines through the same point are called **concurrent**.

:::risba skica
opis: Triangle ABC with vertices A(0, 0), B(6, 0) and C(2, 5). The point D is on BC, E on CA, F on AB. The line segments AD, BE and CF meet at the point P(3, 2.5). BD : DC = 3 : 2, CE : EA = 1 : 3, AF : FB = 2 : 1.
območje: -1; -1 .. 7; 6
enota: 36
lik: 0; 0 -> 6; 0 -> 2; 5 | modra zaprto
črta: 0; 0 -> 3,6; 3 | oranžna
črta: 6; 0 -> 1,5; 3,75 | oranžna
črta: 2; 5 -> 4; 0 | oranžna
točka: 0; 0 | A | levo
točka: 6; 0 | B | desno
točka: 2; 5 | C | nad
točka: 3,6; 3 | D | desno
točka: 1,5; 3,75 | E | levo
točka: 4; 0 | F | pod
točka: 3; 2,5 | P | desno | zelena
:::

Each of the points $D$, $E$, $F$ divides its side in some ratio. We read the ratios by going round the triangle in a circle: from a vertex to a point, from the point to the next vertex. Before you look at the table, guess what their product will be.

| side | ratio | value |
|---|---|---|
| $BC$ | $\frac{BD}{DC}$ | $\frac{3}{2}$ |
| $CA$ | $\frac{CE}{EA}$ | $\frac{1}{3}$ |
| $AB$ | $\frac{AF}{FB}$ | $2$ |

The product is $\frac{3}{2} \cdot \frac{1}{3} \cdot 2 = 1$. **Ceva's theorem** says that this is always true: the cevians $AD$, $BE$ and $CF$ are concurrent exactly when

$$\frac{BD}{DC} \cdot \frac{CE}{EA} \cdot \frac{AF}{FB} = 1$$

You can remember the order by going round $B \to D \to C \to E \to A \to F \to B$.

*A proof with areas.* The triangles $ABD$ and $ADC$ have the same height from $A$, and so do $PBD$ and $PDC$ from $P$. So both pairs have the ratio of areas $\frac{BD}{DC}$. If we subtract $PBD$ from $ABD$ and $PDC$ from $ADC$, the ratio is preserved, so $\frac{BD}{DC} = \frac{S_{ABP}}{S_{CAP}}$. In the same way $\frac{CE}{EA} = \frac{S_{BCP}}{S_{ABP}}$ and $\frac{AF}{FB} = \frac{S_{CAP}}{S_{BCP}}$. When we multiply everything together, the areas cancel and $1$ remains. The converse is also true: if the product is $1$, the line $CP$ meets $AB$ exactly at $F$.

In the simulation below, “Ceva's theorem”, move $D$ and $E$, then press “Make concurrent”. Notice that the product is then $1$. When all three points are at the midpoints, $P$ is the centroid.

:::premisli
$E$ stays where it is, but we move $D$ towards $C$. Which way must $F$ move for the cevians to stay concurrent?
---
Towards $A$. The ratio $\frac{BD}{DC}$ increases, so $\frac{AF}{FB}$ must decrease for the product to stay $1$.
:::

**Menelaus' theorem in a picture.** Now, instead of three cevians, let us take one line that crosses all three lines of the sides (the **line of a side** is the whole line on which the side lies). Such a line is called a **transversal**. In the drawing it crosses $AB$ at $F$, $CA$ at $E$ and the extension of $BC$ beyond $B$ at $D$.

:::risba skica
opis: Triangle ABC with vertices A(0, 0), B(6, 0) and C(2, 4). The line through D(8, −2), F(4.5, 0) and E(1, 2) crosses the side AB at F, the side CA at its midpoint E and the extension of BC beyond B at D. AF : FB = 3 : 1, CE : EA = 1 : 1, BD : DC = 1 : 3.
območje: -1; -3 .. 9; 5
enota: 30
lik: 0; 0 -> 6; 0 -> 2; 4 | modra zaprto
črta: 6; 0 -> 8; -2 | modra črtkano
črta: 0; 2,57 -> 9; -2,57 | oranžna
točka: 0; 0 | A | levo
točka: 6; 0 | B | nad desno
točka: 2; 4 | C | nad
točka: 1; 2 | E | levo
točka: 4,5; 0 | F | pod
točka: 8; -2 | D | pod
:::

The ratios are $\frac{BD}{DC} = \frac{1}{3}$, $\frac{CE}{EA} = 1$ and $\frac{AF}{FB} = 3$, and the product is again $1$. **Menelaus' theorem**: the points $D$, $E$, $F$ on the lines of the sides $BC$, $CA$, $AB$ lie on the same line (are **collinear**) exactly when the product of the same three ratios is $1$ and one or all three of the points lie on the extensions of the sides. If we give the lengths a sign according to direction (directed lengths), this is written as the product $-1$.

*A proof with a parallel line.* Through $C$ let us draw a parallel to $AB$ that meets the transversal at $G$. The triangles $DCG$ and $DBF$ are similar, so $\frac{BD}{DC} = \frac{BF}{CG}$. The triangles $ECG$ and $EAF$ are similar, so $\frac{CE}{EA} = \frac{CG}{AF}$. We multiply: $\frac{BF}{CG} \cdot \frac{CG}{AF} \cdot \frac{AF}{FB} = 1$.

:::premisli
Why does a transversal never cross all three sides in their interiors?
---
A line that does not pass through a vertex divides the plane into two parts, and each vertex lies on one side or the other. The line crosses a side in its interior only if the endpoints of the side are on different sides of it. Three vertices are split $2 : 1$ or $3 : 0$, so the line crosses two sides in their interiors or none.
:::

**Which one when.** Ceva answers the question “do three lines from the vertices meet at one point”, Menelaus answers “do three points lie on a line”. In harder problems we combine the theorems, often on an auxiliary triangle that we put together ourselves.

## Rešeni primeri

### Example 1: a hut on a map

On a map at the scale $1 : 25\,000$ the road $BC$ is $6\,\mathrm{cm}$ long, and the path from $A$ reaches it at $D$, $2.4\,\mathrm{cm}$ from $B$. The path from $B$ divides the road $CA$ in the ratio $CE : EA = 1 : 2$. The road $AB$ is $10\,\mathrm{cm}$ long on the map. All three paths meet at the hut. How far from the village $A$ does the third path reach the road $AB$?

**Podatki:** scale $1 : 25\,000$, $BC = 6\,\mathrm{cm}$, $BD = 2.4\,\mathrm{cm}$, $DC = 3.6\,\mathrm{cm}$, $CE : EA = 1 : 2$, $AB = 10\,\mathrm{cm}$ (on the map)
**Iščemo:** the distance $AF$ in reality

:::formula
Ceva's theorem: $\frac{BD}{DC} \cdot \frac{CE}{EA} \cdot \frac{AF}{FB} = 1$, because the paths are concurrent
:::

**Rešitev:**

1. $\frac{BD}{DC} = \frac{2.4}{3.6} = \frac{2}{3}$.
2. We substitute: $\frac{2}{3} \cdot \frac{1}{2} \cdot \frac{AF}{FB} = 1$, so $\frac{AF}{FB} = 3$.
3. $AF$ is three parts out of four: $AF = \frac{3}{4} \cdot 10 = 7.5\,\mathrm{cm}$.
4. In reality: $7.5\,\mathrm{cm} \cdot 25\,000 = 187\,500\,\mathrm{cm} = 1.875\,\mathrm{km}$.
5. Answer: the third path reaches the road $AB$ about $1.9\,\mathrm{km}$ from the village $A$.

### Example 2: a median and a cevian

In the triangle $ABC$, $D$ is the midpoint of $BC$, and the point $E$ on $CA$ divides the side in the ratio $AE : EC = 2 : 3$. The line segment $BE$ crosses the median $AD$ at $P$. In what ratio does $P$ divide $AD$?

**Podatki:** $BD = DC$, $AE : EC = 2 : 3$, $P = AD \cap BE$
**Iščemo:** $AP : PD$

:::formula
Menelaus for the triangle $ADC$ and the line $B$, $P$, $E$: $\frac{AP}{PD} \cdot \frac{DB}{BC} \cdot \frac{CE}{EA} = 1$
:::

**Rešitev:**

1. The line $BE$ crosses the triangle $ADC$: the side $AD$ at $P$, the side $CA$ at $E$ and the extension of $DC$ at $B$. It is a transversal.
2. Going round $A \to P \to D \to B \to C \to E \to A$ gives the ratios $\frac{AP}{PD}$, $\frac{DB}{BC}$ and $\frac{CE}{EA}$.
3. $\frac{DB}{BC} = \frac{1}{2}$, because $D$ is the midpoint, and $\frac{CE}{EA} = \frac{3}{2}$. Here $B$ is a point on the extension of the side $DC$, so $DB$ and $BC$ are both parts, not a part and the whole.
4. $\frac{AP}{PD} \cdot \frac{1}{2} \cdot \frac{3}{2} = 1$, so $\frac{AP}{PD} = \frac{4}{3}$.
5. Answer: $P$ divides the median in the ratio $AP : PD = 4 : 3$.

### Example 3: where the road crosses the railway

From the villages $A$, $B$ and $C$, straight roads $AD$, $BE$ and $CF$ lead to the opposite sides and meet at a crossroads. The straight railway line $BC$ is $16\,\mathrm{km}$ long, and the point $D$ is $6\,\mathrm{km}$ from $B$. A straight road through $E$ and $F$ crosses the extension of the railway line at the point $Q$. How far is $Q$ from $B$?

**Podatki:** $BC = 16\,\mathrm{km}$, $BD = 6\,\mathrm{km}$, $DC = 10\,\mathrm{km}$, $AD$, $BE$, $CF$ concurrent
**Iščemo:** the distance $QB$

:::formula
Ceva for $D$, $E$, $F$ and Menelaus for $Q$, $E$, $F$, both with the product of the ratios equal to $1$
:::

**Rešitev:**

1. Ceva: $\frac{CE}{EA} \cdot \frac{AF}{FB} = \frac{DC}{BD} = \frac{10}{6} = \frac{5}{3}$.
2. Menelaus for the triangle $ABC$ and the transversal $Q$, $E$, $F$: $\frac{BQ}{QC} \cdot \frac{5}{3} = 1$, so $\frac{BQ}{QC} = \frac{3}{5}$.
3. $E$ and $F$ lie on the sides, so $Q$ is on the extension. Because $BQ < QC$, it lies beyond $B$.
4. Let $QB = q$. The equation $\frac{q}{q + 16} = \frac{3}{5}$ gives $5q = 3q + 48$, so $q = 24$.
5. Answer: the road crosses the extension of the railway line $24\,\mathrm{km}$ from $B$.

Notice: $\frac{BQ}{QC} = \frac{BD}{DC}$. The point $Q$ divides $BC$ from the outside in the same ratio as $D$ does from the inside. If $D$ were the midpoint, $EF$ would be parallel to $BC$.

### Example 4 – your turn: a bypass

The road $BC$ is $6\,\mathrm{km}$ long. A straight bypass crosses the road $AB$ at $F$, where $AF : FB = 1 : 2$, the road $CA$ at $E$, where $CE : EA = 3 : 1$, and the line $BC$ at $D$. Where is $D$?

**Podatki:** $BC = 6\,\mathrm{km}$, $AF : FB = 1 : 2$, $CE : EA = 3 : 1$
**Iščemo:** the position of the point $D$ and the distance $BD$

:::formula
Menelaus' theorem: $\frac{BD}{DC} \cdot \frac{CE}{EA} \cdot \frac{AF}{FB} = 1$, because $D$, $E$, $F$ are on a line
:::

**Rešitev:**

1. We substitute: $\frac{BD}{DC} \cdot 3 \cdot \frac{1}{2} = 1$.
2. Express $\frac{BD}{DC}$, find out on which side $D$ is, and calculate $BD$ yourself.

:::premisli
Where is $D$, and how far from $B$?
---
$\frac{BD}{DC} = \frac{2}{3}$. $E$ and $F$ are on the sides, so $D$ is on the extension, and because $BD < DC$, beyond $B$. From $\frac{x}{x + 6} = \frac{2}{3}$ it follows that $x = 12$: $D$ is $12\,\mathrm{km}$ from $B$.
:::

## Pogoste napake

- **The ratios do not go round in a circle.** The form $\frac{BD}{DC} \cdot \frac{EA}{CE} \cdot \frac{AF}{FB}$ seems equivalent, since “all three sides are in it”. But one fraction is upside down, so the product is no longer $1$ unless $CE = EA$. Always go round the triangle: vertex, point, vertex, point …
- **A part against the whole.** Instead of $\frac{BD}{DC}$ a student takes $\frac{BD}{BC}$, because the length $BC$ is given. But the theorems talk about parts. Each fraction contains the distances from the same point to the two endpoints of its side.
- **Mixing up the theorems.** Ceva is for three lines from the vertices through the same point, Menelaus for three points on one line. With Menelaus one or three points are always on the extensions. Anyone who puts all the points on the sides for Menelaus gets an impossible picture.
- **Area with the linear scale.** At the scale $1 : 50\,000$, $1\,\mathrm{cm}^2$ is $0.25\,\mathrm{km}^2$ in reality, not $0.5\,\mathrm{km}^2$. The areas of similar figures are in the ratio $k^2$.

## Povzetek

- Similar figures have equal angles and proportional sides with the scale factor $k$; the areas are in the ratio $k^2$. Ratios of lengths on a map are the same as in reality.
- Tools for ratios: a parallel line (similar triangles) and a common height (the ratio of the areas is the ratio of the bases).
- Ceva's theorem: for $D$, $E$, $F$ in the interiors of the sides, $AD$, $BE$, $CF$ are concurrent exactly when $\frac{BD}{DC} \cdot \frac{CE}{EA} \cdot \frac{AF}{FB} = 1$.
- Menelaus' theorem: $D$, $E$, $F$ on the lines of the sides are collinear exactly when the same product is $1$ and one or all three of the points are on the extensions.
- Write the fractions by going round $B \to D \to C \to E \to A \to F \to B$; each contains two distances from the same point.
- In harder problems choose an auxiliary triangle and a transversal, or combine Ceva and Menelaus.

## Drugače: Z analogijo

Imagine currency exchange offices on a trip. For $1$ euro you get $\frac{3}{2}$ units of currency X, for one unit of X you get $\frac{1}{3}$ of a unit of currency Y, and for one unit of Y $2$ euros. If you exchange a euro all the way round, you come back with $\frac{3}{2} \cdot \frac{1}{3} \cdot 2 = 1$ euro: the circle is “fair”.

Ceva's theorem is the same condition. Each point on a side is an exchange office between two vertices, and the ratio is the exchange rate. The cevians meet at one point exactly when going round the triangle brings neither profit nor loss. That is why you have to go round in a circle: the exchange does not work if you change direction on the way.

## Drugače: Iz vsakdanjega življenja

At the vertices $A$, $B$ and $C$ of a triangular tray we put weights with the masses $1\,\mathrm{kg}$, $2\,\mathrm{kg}$ and $3\,\mathrm{kg}$. Where do you support it with a finger so that it stays balanced?

The weights at $B$ and $C$ alone would be balanced by the point $D$ on $BC$, closer to the heavier weight: $\frac{BD}{DC} = \frac{3}{2}$. In the same way we get $\frac{CE}{EA} = \frac{1}{3}$ and $\frac{AF}{FB} = 2$. The balance point of all three weights lies on all three line segments $AD$, $BE$, $CF$, so these meet at one point. The product of the ratios is $\frac{3}{2} \cdot \frac{1}{3} \cdot 2 = 1$, as in the first drawing. Competitors call this method “mass points”.

## Preveri se

? On a map, from each of the villages $A$, $B$, $C$ a straight road leads to the opposite side of the triangle: $AD$, $BE$ and $CF$. What does it mean that these roads are concurrent?
- All three are the same length.
~ The length of the roads does not matter for concurrency; roads of different lengths can also meet at one point.
+ All three go through the same point.
- All three divide the opposite sides into halves.
~ Those are the medians, just one special case of concurrent cevians.
- All three are parallel to each other.
~ Parallel lines do not meet, but concurrent ones have a common point.
> Concurrent lines have a common point. For cevians we check this with Ceva's theorem.

? The roads $AD$, $BE$ and $CF$ meet at one point. Read the distances (in km) from the map and calculate $AF$ if $AB = 5\,\mathrm{km}$.
:::risba skica
opis: Triangle ABC with AB = 5 km. The point D on BC is 2 km from B and 4 km from C. The point E on CA is 3 km from C and 1 km from A. The cevians AD, BE and CF meet at the same point; F lies on AB.
območje: -1; -1 .. 6; 5
enota: 40
lik: 0; 0 -> 5; 0 -> 0,5; 3,97 | modra zaprto
črta: 0; 0 -> 3,5; 1,32 | oranžna
črta: 5; 0 -> 0,13; 0,99 | oranžna
črta: 0,5; 3,97 -> 2; 0 | oranžna
točka: 0; 0 | A | levo
točka: 5; 0 | B | desno
točka: 0,5; 3,97 | C | nad
točka: 3,5; 1,32 | D | desno
točka: 0,13; 0,99 | E | levo
točka: 2; 0 | F | pod
napis: 4,4; 0,9 | 2 | desno
napis: 2,2; 2,8 | 4 | desno
napis: 0,1; 2,6 | 3 | levo
napis: 0; 0,5 | 1 | levo
:::
= 2 km | 0.01
~ 3 | You turned the ratio upside down: from Ceva it follows that $\frac{AF}{FB} = \frac{2}{3}$, not $\frac{3}{2}$.
~ 4.29 | You wrote the fraction for $CA$ as $\frac{EA}{CE}$. Going round in a circle gives $\frac{CE}{EA} = 3$.
~ 2.5 | You took a part against the whole, $\frac{BD}{BC} = \frac{2}{6}$. The fraction contains the two parts of the side: $\frac{BD}{DC} = \frac{2}{4}$.
> $\frac{BD}{DC} \cdot \frac{CE}{EA} \cdot \frac{AF}{FB} = \frac{1}{2} \cdot 3 \cdot \frac{AF}{FB} = 1$, so $\frac{AF}{FB} = \frac{2}{3}$ and $AF = \frac{2}{5} \cdot 5 = 2\,\mathrm{km}$.

? The points $D$, $E$ and $F$ lie in the interiors of the sides $BC$, $CA$ and $AB$, and the product $\frac{BD}{DC} \cdot \frac{CE}{EA} \cdot \frac{AF}{FB}$ is $1$. Which of these definitely follows?
- The points $D$, $E$ and $F$ lie on the same line.
~ This would be the claim of Menelaus' theorem, but that requires one or three points on the extensions. A line cannot cross all three sides in their interiors.
+ The line segments $AD$, $BE$ and $CF$ go through the same point.
- The points $D$, $E$ and $F$ are the midpoints of the sides.
~ The midpoints do give the product $1$, but so do the ratios $\frac{3}{2}$, $\frac{1}{3}$ and $2$. The product does not determine the individual ratios.
> All three points are on the sides, so the converse of Ceva's theorem applies: the cevians are concurrent. The same product with one or three points on the extensions would mean that the points are collinear (Menelaus).

? On a map at the scale $1 : 50\,000$ a triangular lake has the area $2\,\mathrm{cm}^2$. What is its area in reality?
- $1\,\mathrm{km}^2$
~ You multiplied the area by the linear scale ($1\,\mathrm{cm}$ is $0.5\,\mathrm{km}$). The area increases with the square of the scale.
+ $0.5\,\mathrm{km}^2$
- $0.25\,\mathrm{km}^2$
~ This is the area of one square centimetre; on the map the lake has $2\,\mathrm{cm}^2$.
> $1\,\mathrm{cm}^2$ on the map is $(0.5\,\mathrm{km})^2 = 0.25\,\mathrm{km}^2$, so $2\,\mathrm{cm}^2$ corresponds to $0.5\,\mathrm{km}^2$.

? Put in order the steps for solving a problem with Menelaus' theorem.
1. Find a triangle and a line that crosses the lines of all three of its sides.
2. Go round the triangle: a vertex, a point on the side, the next vertex and so on.
3. Write down the product of the three ratios and set it equal to $1$.
4. Substitute the known ratios and express the unknown ratio.
5. From the ratio determine on which side the point on the extension is, and calculate the distance.
> First you choose the triangle and the transversal, and only then do you write down the ratios in a circle. You determine the position of the point on the extension at the end, from the ratio you obtained.

:::simboli
A, B, C | vertices of the triangle (villages) | | |
D, E, F | points on the lines of the sides $BC$, $CA$, $AB$ | | |
P | intersection of the cevians | | |
Q | intersection of the road $EF$ with the extension of $BC$ | | |
G | intersection of the transversal with the parallel through $C$ | | | in the proof of Menelaus' theorem
S | area of a triangle | | | $S_{ABP}$ is the area of the triangle $ABP$
q, x | the distance we are looking for from $B$ to a point on the extension | | km |
k | scale factor of similarity | | – | areas increase $k^2$ times
:::

<<RACUN
vrednost: 2.4/3.6 | 2/3
resi: (2/3)*(1/2)*x = 1 | x | 3
vrednost: 3/4*10 | 7.5
enote: 7.5*25000*cm | 1.875*km
resi: x*(1/2)*(3/2) = 1 | x | 4/3
vrednost: 10/6 | 5/3
resi: x*(5/3) = 1 | x | 3/5
resi: q/(q + 16) = 3/5 | q | 24
resi: x*3*(1/2) = 1 | x | 2/3
resi: q/(q + 6) = 2/3 | q | 12
vrednost: 3/2*1/3*2 | 1
vrednost: 1/3*1*3 | 1
resi: (1/2)*3*x = 1 | x | 2/3
vrednost: 2/5*5 | 2
vrednost: 3/5*5 | 3
vrednost: 6/7*5 | 4.29
resi: (1/3)*3*x = 1 | x | 1
vrednost: 1/2*5 | 2.5
vrednost: 2*50000^2/10^10 | 0.5
vrednost: 0.5^2 | 0.25
>>
