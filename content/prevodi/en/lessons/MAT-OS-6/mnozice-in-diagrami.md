---
izvirnik: cf680b04c46a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

After a trip a tour guide counts his group. $12$ people visited Piran and $9$ people visited Postojna Cave. Everyone was in at least one of the two places. But there are only $16$ people altogether.

How is this possible? After all, $12 + 9 = 21$, not $16$!

Nobody has disappeared. Some people were **in both** places, so the guide counted them twice: once for Piran and once for the cave. There are $21 - 16 = 5$ of them.

When we sort the data into the right diagram, such a “riddle” solves itself. Diagrams help us organise places on a map, passengers on a bus, stamps in an album or answers in a survey. From them we can quickly read how many there are of each.

## Razlaga

**Set and element.** The list of places that one family has visited is a **set**. Each place on this list is an **element** of the set. A set can be given by a list (Piran, Koper, Bled) or by a property (all the places on the Slovenian coast). For every object we must be able to decide: is it in the set or not?

**Euler-Venn diagram.** Draw a large rectangle on a sheet of paper. It contains all the places we are talking about. Inside the rectangle draw two circles that partly overlap:

- the left circle $A$: the places that Ana has visited;
- the right circle $B$: the places that Bor has visited.

This gives you four regions. The overlap of the circles is in the middle. To the left of it is the part “only $A$”, to the right the part “only $B$”. Outside both circles, but still in the rectangle, are the places where neither of them has been.

You write each element **exactly once**, in the region where it belongs. A place that both of them have visited goes in the overlap, not in each circle separately.

:::premisli
Ana has been to Koper, Bor has not. Bor has been to Kranj, Ana has not. Neither of them has been to Celje. In which region do you write each of these three places?
---
Koper in the left part (only $A$), Kranj in the right part (only $B$), and Celje in the rectangle outside both circles. Celje belongs in the diagram too, because it is one of the places we are talking about.
:::

**Intersection and union.** The overlap of the circles is the **intersection**. It contains the elements that are in $A$ **and** in $B$ at the same time. The whole area covered by the two circles together is the **union**. It contains the elements that are in $A$ **or** in $B$ (or in both). The intersection is always part of the union.

**Carroll diagram.** We can also sort the places into a table. The rows tell us about one property, the columns about the other:

| | by the sea | not by the sea |
|---|---|---|
| **has a railway** | Koper | Ljubljana |
| **has no railway** | Piran | Bovec |

Every place falls into **exactly one** cell, because you answer both questions with yes or no. The top left cell is the intersection of the properties “by the sea” and “has a railway”. The first row and the first column together are their union.

:::premisli
Why does a Carroll diagram for two properties always have $4$ cells, and a Venn diagram also $4$ regions (counting the one outside the circles)?
---
Because with two properties there are $4$ possible combinations of answers: yes-yes, yes-no, no-yes and no-no. Both diagrams show the same $4$ groups, they are just drawn differently.
:::

In the simulation below, “Venn diagram: intersection and union”, the even numbers are already chosen for $A$ and the numbers divisible by $3$ for $B$, and the intersection is shown: it contains only $6$, $12$ and $18$, because these numbers are both even and divisible by $3$. Before you switch to the union, predict which numbers will be in it. Then check and compare.

**Writing it with symbols.** Once the picture is clear, we can write it more briefly:

- we write a set with curly brackets: $A = \{\text{Piran}, \text{Koper}, \text{Bled}\}$;
- we read $\text{Bled} \in A$ as “Bled is an element of the set $A$”, and $\text{Kranj} \notin A$ as “Kranj is not an element of the set $A$”;
- we write the intersection as $A \cap B$ and the union as $A \cup B$.

The symbol $\cap$ is like a horseshoe turned upside down: “and”. The symbol $\cup$ is like a bowl that catches everything: “or”.

## Rešeni primeri

### Example 1 (easier): a Carroll diagram from a map

On a tourist map of a valley there is a label next to every place. Lipa: castle, swimming pool. Breg: castle. Vrh: swimming pool. Log: nothing. Gaj: castle, swimming pool. Sort the places into a Carroll diagram.

**Podatki:** five places with labels (Lipa: castle and swimming pool; Breg: castle; Vrh: swimming pool; Log: neither; Gaj: castle and swimming pool)
**Iščemo:** the sorting into a diagram with the rows “has a castle / has no castle” and the columns “has a swimming pool / has no swimming pool”

:::formula
For each place answer two questions: does it have a castle? does it have a swimming pool? The answers determine exactly one cell.
:::

**Rešitev:**

1. Lipa and Gaj have both, so they go in the cell “castle and swimming pool”.
2. Breg has only a castle: the cell “castle, no swimming pool”.
3. Vrh has only a swimming pool: the cell “no castle, with a swimming pool”.
4. Log has neither, so it goes in the cell “no castle, no swimming pool”. This place belongs in the diagram too.

| | has a swimming pool | has no swimming pool |
|---|---|---|
| **has a castle** | Lipa, Gaj | Breg |
| **has no castle** | Vrh | Log |

Answer: there is at least one place in every cell, and the most places (two) are in the cell “castle and swimming pool”.

### Example 2: the intersection and union of two journeys

In the summer Ana visited the places $A = \{\text{Piran}, \text{Koper}, \text{Bled}, \text{Postojna}\}$, and Bor visited $B = \{\text{Bled}, \text{Postojna}, \text{Ptuj}\}$. Find the intersection and the union. How many different places did they visit altogether?

**Podatki:** the set $A$ with $4$ elements, the set $B$ with $3$ elements
**Iščemo:** $A \cap B$, $A \cup B$ and the number of elements of the union

:::formula
Intersection: the elements that are in $A$ and in $B$. Union: the elements that are in $A$ or in $B$, each written once.
:::

**Rešitev:**

1. We look for the common places, because they go in the overlap of the circles: $A \cap B = \{\text{Bled}, \text{Postojna}\}$.
2. Only in $A$ are Piran and Koper, only in $B$ is Ptuj.
3. All three regions belong to the union, each place once: $A \cup B = \{\text{Piran}, \text{Koper}, \text{Bled}, \text{Postojna}, \text{Ptuj}\}$.
4. We count: $2 + 2 + 1 = 5$.

Answer: altogether they visited $5$ different places, and both of them saw Bled and Postojna.

### Example 3 (harder): missing cells in a table

There are $40$ hikers and bathers at a meeting point. $22$ of them came by train, the others by bus. $25$ are going to the seaside, the others to the mountains. $14$ came by train and are going to the seaside. How many are there in each cell of the Carroll diagram?

**Podatki:** $40$ in total, $22$ by train, $25$ to the seaside, $14$ by train and to the seaside
**Iščemo:** the numbers in all four cells

:::formula
The cells in one row add up to the row total, the cells in one column add up to the column total, and all four cells add up to everyone.
:::

**Rešitev:**

1. By train to the mountains: the “train” row has $22$, of which $14$ to the seaside, so $22 - 14 = 8$.
2. By bus to the seaside: the “seaside” column has $25$, of which $14$ by train, so $25 - 14 = 11$.
3. By bus to the mountains: from the total we subtract the “train” row and the cell from step 2, $40 - 22 - 11 = 7$.
4. Check: $14 + 8 + 11 + 7 = 40$.

| | seaside | mountains |
|---|---|---|
| **train** | $14$ | $8$ |
| **bus** | $11$ | $7$ |

Answer: $14$ passengers by train to the seaside, $8$ by train to the mountains, $11$ by bus to the seaside and $7$ by bus to the mountains.

### Example 4 – your turn

There are $30$ pupils in a class. $18$ of them have already flown in a plane, $12$ have travelled by ship, and $7$ pupils have done both. How many pupils have not yet been on a plane or on a ship?

**Podatki:** $30$ in total, plane $18$, ship $12$, both $7$
**Iščemo:** the number of pupils outside both circles

:::formula
Number in the union = only plane + both + only ship. Outside the circles = everyone − union.
:::

**Rešitev:**

1. We write $7$ in the intersection.
2. Only plane: $18 - 7 = 11$. Only ship: $12 - 7 = 5$.
3. Calculate the union and then also the number outside the circles.

:::premisli
How many are in the union, and how many are outside both circles?
---
There are $11 + 7 + 5 = 23$ pupils in the union and $30 - 23 = 7$ pupils outside the circles.
:::

## Pogoste napake

- **Counting twice.** “Piran $12$, the cave $9$, together $21$.” This counts the people in the intersection twice. Correct: each element is in the diagram only once. Add the regions, or subtract the intersection from the sum: $12 + 9 - 5 = 16$.
- **Swapping “and” and “or”.** A pupil writes all the places of both families in the intersection. But the intersection requires both at once, so it contains only the places that both families have visited. Ask yourself: must an element have both properties (intersection), or is one enough (union)?
- **Forgetting the region outside the circles.** A pupil leaves out a place that nobody has visited. This place is also an element of the rectangle. In “how many have neither” problems this region is exactly the answer.
- **The same element in two regions.** We write Bled in circle $A$ and again in circle $B$, instead of in the overlap. The diagram then looks as if these were two places. An element that is in both sets belongs in the intersection, and only once.

## Povzetek

- A set is a group of objects, and each of them is an element. $x \in A$: $x$ is in $A$; $x \notin A$: it is not in $A$.
- Euler-Venn diagram: circles in a rectangle. The overlap is the intersection, both circles together are the union, and outside the circles are the elements with neither property.
- Intersection $A \cap B$: the elements in $A$ **and** in $B$. Union $A \cup B$: the elements in $A$ **or** in $B$.
- Carroll diagram: a table, with the rows for one property and the columns for the other; every element is in exactly one cell.
- You write each element once. When counting the union, you do not count the intersection twice.

## Drugače: Z analogijo

Imagine the circles as two circles of light cast on the floor by two lamps, partly overlapping. Where only the left lamp shines is “only $A$”. Where both shine, the floor is lit twice: this is the intersection. Where neither shines it is dark: these are the elements outside the circles.

If you ask “where is it light?”, the answer is the whole lit part, no matter which lamp is shining. This is the union. If you ask “where do both shine?”, the answer is only the double part. This is the intersection. A patch of floor that is lit twice is still only one patch, so you do not count it twice.

## Drugače: Iz vsakdanjega življenja

On a school trip the teacher asks:

- “Raise your hand if you have a map with you.” The pupils in set $A$ raise their hands.
- “Raise your hand if you have a phone.” The pupils in set $B$ raise their hands.
- “Now stand up if you have a map **and** a phone.” Only the pupils from the intersection stand up.
- “Everyone who has a map **or** a phone, get on the bus.” The union gets on the bus, including those with both, but each of them takes only one seat.

Anyone who has neither stays on the pavement. They are part of the class too, only outside both circles.

## Preveri se

? On a map, $A$ is the set of places by the sea and $B$ is the set of places with a castle. What is the intersection $A \cap B$?
- All the places that are by the sea or have a castle.
~ This is the union. For the intersection a place must have both properties at once.
+ The places that are by the sea and have a castle.
- The places that are not by the sea and have no castle.
~ These are the places outside both circles, they have neither of the properties.
> The intersection is the elements that are in $A$ and in $B$ at the same time: a place must be by the sea and have a castle.

? Ana: $A = \{\text{Piran}, \text{Koper}, \text{Bled}, \text{Ptuj}, \text{Celje}\}$. Bor: $B = \{\text{Bled}, \text{Ptuj}, \text{Kranj}\}$. Put the sets in order by number of elements, from the smallest to the largest.
- $B$, $A \cap B$, $A$, $A \cup B$
~ The intersection is part of each of the two sets, so it cannot have more elements than $B$.
- $A \cap B$, $B$, $A \cup B$, $A$
~ The union contains all the elements of $A$ and Kranj as well, so it has more elements than $A$.
+ $A \cap B$, $B$, $A$, $A \cup B$
> The intersection has $2$ elements, $B$ has $3$, $A$ has $5$, and the union has $6$. The intersection cannot have more elements than $A$ or $B$, and the union cannot have fewer.

? Ana has been to Koper, Bor has not. What happens to the intersection $A \cap B$ and the union $A \cup B$ if Bor now visits Koper too?
- The union gets one more element, the intersection stays the same.
~ Koper is already in the union, because it is in $A$. We write an element in a set only once.
+ The intersection gets one more element, the union stays the same.
- The intersection and the union each get one more element.
~ The union does not change, because Koper was already in it before, from Ana.
> Koper is now in $A$ and in $B$, so it moves into the intersection. The union stays the same, because Koper was already in it.

? There are $20$ children on a trip. $13$ of them swam, $10$ went on a hike, and each did at least one of these. How many swam and went on the hike?
- $23$
~ This is $13 + 10$. This sum counts the children in the intersection twice and is larger than the number of all the children.
+ $3$
- $7$
~ This is $20 - 13$: the children who did not swim. They only went on the hike.
> $13 + 10 = 23$, which is $3$ more than $20$. The sum counted these $3$ children twice, because they are in the intersection.

? There are $32$ pupils in a class. $20$ of them have been to the seaside, $15$ to the mountains, $9$ to both. How many have been neither to the seaside nor to the mountains?
- $26$
~ This is the number in the union, that is, of those who have been to at least one of them. You have to subtract it from the total.
- $9$
~ $9$ have been to both, and this is the intersection, not the region outside the circles.
+ $6$
- $0$
~ With $20 + 15 = 35$ it seems that everyone has been somewhere, but the sum counted $9$ pupils twice.
> There are $20 + 15 - 9 = 26$ pupils in the union and $32 - 26 = 6$ outside the circles.

:::simboli
A | the set $A$ (for example the places that Ana has visited) | |
B | the set $B$ (for example the places that Bor has visited) | |
:::
