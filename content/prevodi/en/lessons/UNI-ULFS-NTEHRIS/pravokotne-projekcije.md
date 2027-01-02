---
izvirnik: 954e2ca9e971
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A puzzle to start with. A designer of phone accessories sends you two sketches of a small stand. When you look at the stand from the front, you see a square with side $40\,\mathrm{mm}$. When you look at it from above, you again see a square with side $40\,\mathrm{mm}$. What is the stand like? Before you read on, find at least three different solids that match both sketches.

A cube is the first that comes to mind. But a wedge fits too: a triangular prism that has a square outline from the front and from above, but a right-angled triangle from the side. A quarter of a cylinder fits, and many other things as well. All these shapes differ only when you look from the side.

The puzzle shows the essence of the topic. A single picture that we “flatten” onto paper loses one dimension. A technical drawing must describe a solid so that a worker or a CNC machine makes it without guessing. That is why we draw several views according to strict rules and add axonometry for a quick impression of the shape.

## Razlaga

**1. Photograph and orthographic projection.** The phone in your pocket can already make a picture of a solid. In a photograph all the light rays pass through one point, the lens. Such a mapping is called a **central projection**: in the picture a nearby edge is longer than an equally long distant one, and parallel edges converge.

In an **orthographic projection** we imagine that the **projection rays** are parallel to one another and perpendicular to the **projection plane** (the plane of the drawing). Every point of the solid is mapped straight onto the plane. The differences are collected in the table:

| Property | Photograph | Orthographic projection |
|---|---|---|
| rays | through one point | parallel |
| parallel edges | converge | remain parallel |
| dimensions | depend on the distance | true for faces parallel to the plane |
| depth | can be seen | is lost |

The last row is the price for true dimensions. From one view you cannot tell the depth, which is exactly the difficulty in the puzzle.

**2. The three main views.** We place the solid so that its main faces are parallel to three mutually perpendicular planes. Then we project it onto each one separately:

- the **front view** (view from the front) shows the width and height; we choose it so that it tells the most about the shape;
- the **top view** (view from above) shows the width and depth;
- the **side view** (view from the left) shows the depth and height.

Every dimension therefore appears in two views. The front view and the top view share the width, the front view and the side view share the height. Edges that are hidden by the solid in a view are drawn with a dashed line, as specified by the standard for types of lines.

:::premisli
The stand from the puzzle can also be a quarter of a cylinder. What will its side view be like, and which dimension will it share with the top view?
---
A quarter of a circle with radius $40\,\mathrm{mm}$; in the front view and the top view the curvature cannot be seen. The dimension shared with the top view is the depth, $40\,\mathrm{mm}$: the top view and the side view both show how deep the solid is.
:::

There are six possible directions of viewing perpendicular to the faces of a cuboid: from the front, above, left, right, below and behind. We put only as many views on the drawing as we need for the shape to be unambiguous. For a flat phone two are often enough, for the stand from the puzzle we need three.

**3. Arrangement of the views.** We do not draw the views just anywhere. The vertical and the horizontal projection plane divide space into four parts, **quadrants**. The standard recognises two arrangements, which differ in the quadrant in which the solid stands:

- **European arrangement** (method E, first quadrant). The solid is between the observer and the plane, and the image falls on the plane *behind* the solid, like a shadow. The top view therefore lies *below* the front view and the view from the left *to the right* of the front view.
- **American arrangement** (method A, third quadrant). The plane is between the observer and the solid, like the glass of a shop window. The top view lies *above* the front view and the view from the left *to the left* of the front view.

The symbol of a truncated cone in the title block tells you which arrangement the drawing uses. In Europe method E is usual.

Imagine the planes as two walls of a box. After projecting we **unfold** them into the plane of the drawing: the horizontal one rotates about the edge it shares with the vertical one.

:::premisli
In the European arrangement, the front side of the solid in the top view faces *away* from the front view, that is, downwards. Why?
---
During unfolding the horizontal plane rotates about the edge where it meets the vertical plane, and the vertical plane is *behind* the solid. The back of the solid is next to this edge, that is, next to the front view, and the front side is the farthest from it.
:::

We leave equal spacing between the views. Shared dimensions must be aligned: the top view is vertically below the front view, the side view is at the same height.

**4. Axonometry.** Three views are precise, but you have to put them together in your head. Axonometry does the opposite: we rotate the solid relative to the plane so that in *one* orthographic projection we see three faces at once. Edges parallel to the three axes of the solid are laid off along three **axonometric axes**.

- **Isometric projection**: all three axes make angles of $120^\circ$ with one another; the height axis is vertical, the width and depth axes are $30^\circ$ above the horizontal. All three directions are shortened equally, by the factor $k \approx 0.82$. In practice we draw a **simplified isometric projection** with $k = 1$: we lay off the dimensions unchanged, so the picture is slightly enlarged.
- **Dimetric projection**: one axis is $7^\circ$ above the horizontal with scale $1$, the other, the depth axis, is $42^\circ$ above the horizontal with scale $\tfrac{1}{2}$. We therefore lay off half of the depth.

True dimensions hold only along the axes. You do not measure a sloping edge or a diagonal in an axonometric picture with a ruler.

## Rešeni primeri

### Example 1: views of a phone

A smartphone is a cuboid: width $71\,\mathrm{mm}$, height $147\,\mathrm{mm}$, depth $8\,\mathrm{mm}$. We draw it at a scale of $1 : 1$ and choose the view of the screen as the front view. What dimensions do the front view, the top view and the side view have?

**Podatki:** width $a = 71\,\mathrm{mm}$, height $h = 147\,\mathrm{mm}$, depth $c = 8\,\mathrm{mm}$, scale $1 : 1$
**Iščemo:** the dimensions of the rectangles in the three views

:::formula
Front view: $a \times h$; top view: $a \times c$; side view: $c \times h$
:::

**Rešitev:**

1. The front view shows the screen, that is, the width and height: a rectangle $71\,\mathrm{mm} \times 147\,\mathrm{mm}$.
2. The top view looks at the upper edge of the phone, and we see the width and depth: $71\,\mathrm{mm} \times 8\,\mathrm{mm}$.
3. The side view looks at the left edge, and we see the depth and height: $8\,\mathrm{mm} \times 147\,\mathrm{mm}$.
4. We check the shared dimensions: $71\,\mathrm{mm}$ is in the front view and the top view, $147\,\mathrm{mm}$ in the front view and the side view, $8\,\mathrm{mm}$ in the top view and the side view.
5. Answer: the views are the rectangles $71 \times 147$, $71 \times 8$ and $8 \times 147$ (in mm).

### Example 2: space on the sheet

A phone stand is $80\,\mathrm{mm}$ wide, $60\,\mathrm{mm}$ high and $50\,\mathrm{mm}$ deep. We draw the front view, the top view and the view from the left at a scale of $1 : 1$ in the European arrangement, with a spacing of $20\,\mathrm{mm}$ between the views. Where does each view lie, and how large a rectangle does the group of views occupy on the sheet?

**Podatki:** $a = 80\,\mathrm{mm}$, $h = 60\,\mathrm{mm}$, $c = 50\,\mathrm{mm}$, spacing $d = 20\,\mathrm{mm}$, method E
**Iščemo:** the arrangement of the views, the total width $B$ and height $H$

:::formula
$B = a + d + c$, $H = h + d + c$
:::

**Rešitev:**

1. Method E: the top view below the front view, the view from the left to the right of the front view.
2. In the horizontal row are the front view ($a$ wide) and the side view ($c$ wide, because it shows the depth): $B = 80 + 20 + 50 = 150\,\mathrm{mm}$.
3. In the vertical column are the front view ($h$ high) and the top view ($c$ high, because it shows the depth): $H = 60 + 20 + 50 = 130\,\mathrm{mm}$.
4. Answer: the front view is at the top left, the top view below it, the side view to the right of the front view. The group occupies $150\,\mathrm{mm} \times 130\,\mathrm{mm}$ and fits easily on an A4 sheet.

### Example 3: an earphone case in axonometry

A case for wireless earphones is $60\,\mathrm{mm}$ wide, $30\,\mathrm{mm}$ high and $50\,\mathrm{mm}$ deep. For the instructions we draw it in a simplified isometric projection, and for comparison also in a dimetric projection with the depth on the $42^\circ$ axis. (a) How long are the drawn edges in the two pictures? (b) What are the width and height of the isometric picture on paper?

**Podatki:** $a = 60\,\mathrm{mm}$, $h = 30\,\mathrm{mm}$, $c = 50\,\mathrm{mm}$; isometric $k = 1$, axes $30^\circ$; dimetric: scale $1$ on the $7^\circ$ axis, $\tfrac{1}{2}$ on the $42^\circ$ axis
**Iščemo:** the drawn lengths of the edges, the width $B$ and height $H$ of the isometric picture

:::formula
Dimetric: $c' = \tfrac{1}{2} c$; isometric: $B = (a + c)\cos 30^\circ$, $H = h + (a + c)\sin 30^\circ$
:::

**Rešitev:**

1. Simplified isometric projection: we lay off all the dimensions unchanged, so the edges are $60$, $30$ and $50\,\mathrm{mm}$.
2. Dimetric projection: the width on the $7^\circ$ axis stays $60\,\mathrm{mm}$, the height vertically $30\,\mathrm{mm}$, and the depth on the $42^\circ$ axis is halved: $c' = 0.5 \cdot 50 = 25\,\mathrm{mm}$.
3. Isometric projection, width of the picture: the width and the depth run at an angle of $30^\circ$, each to its own side, so their horizontal parts add up. $B = 110 \cdot \cos 30^\circ \approx 95.3\,\mathrm{mm}$.
4. Height of the picture: the vertical edge plus the two vertical parts of the sloping edges, $H = 30 + 110 \cdot \sin 30^\circ = 30 + 55 = 85\,\mathrm{mm}$.
5. Answer: in the isometric projection the edges are $60$, $30$, $50\,\mathrm{mm}$, in the dimetric projection $60$, $30$ and $25\,\mathrm{mm}$. The isometric picture occupies approximately $95\,\mathrm{mm} \times 85\,\mathrm{mm}$.

### Example 4: your turn

A power bank has a front view in the shape of a rectangle $90\,\mathrm{mm} \times 20\,\mathrm{mm}$ (width × height) and a top view $90\,\mathrm{mm} \times 60\,\mathrm{mm}$ (width × depth). What is the view from the left like, and where do you place it in the European arrangement?

**Podatki:** front view $90 \times 20\,\mathrm{mm}$, top view $90 \times 60\,\mathrm{mm}$, method E
**Iščemo:** the dimensions and position of the side view

:::formula
Side view: depth × height
:::

**Rešitev:**

1. We take the height from the front view: $20\,\mathrm{mm}$.
2. We take the depth from the top view: $60\,\mathrm{mm}$.
3. Put the dimensions together and determine the position, then check:

:::premisli
What is the side view like, and where does it lie?
---
A rectangle $60\,\mathrm{mm} \times 20\,\mathrm{mm}$ (depth × height). In method E it lies to the right of the front view, at the same height as the front view.
:::

## Pogoste napake

- **Top view above the front view.** Anyone who has seen American drawings places the top view above the front view and the view from the left on the left. With method E this is wrong, because in the first quadrant the image falls behind the solid. Remedy: first look at the symbol in the title block, then arrange the views.
- **Depth turned towards the front view.** In method E the front side of the solid is at the bottom in the top view and on the right in the view from the left, that is, away from the front view. Anyone who turns it towards the front view draws a mirror-image solid. Remedy: imagine that the planes unfold about the edge behind the solid.
- **Two views are always enough.** The puzzle with the cube and the wedge shows that they are not. Remedy: check whether two different solids could give the same two views; if so, add a third.
- **Perspective in a view.** Anyone who draws from a photograph draws the distant edge shorter. In an orthographic projection two equally long edges parallel to the plane have equally long images.
- **Measuring along an arbitrary direction in axonometry.** True dimensions (or halved ones in the dimetric projection) hold only along the axes. The diagonal of a face or a sloping edge does not have its true length in the picture. Remedy: construct the points with displacements along the axes. In the dimetric projection do not forget to halve the depth.

## Povzetek

- Orthographic projection: parallel rays perpendicular to the plane. Faces parallel to the plane have their true size; the depth is lost.
- Main views: front view (width, height), top view (width, depth), side view (depth, height). Every dimension is in two views.
- We draw as many views as needed for the shape to be unambiguous; hidden edges are drawn dashed.
- Method E: top view below the front view, view from the left on the right. Method A: top view above the front view, view from the left on the left. The symbol is in the title block.
- Axonometry shows three faces in one picture. Isometric: axes $120^\circ$, simplified $k = 1$. Dimetric: axes $7^\circ$ and $42^\circ$, half the depth.
- We lay off dimensions only along the axes.

## Za izpit

You must be able to give:

- the definition of an orthographic projection and its differences from a central one (rays, parallelism of edges, dimensions, depth);
- what the front view, top view and side view show, which dimensions they share and how many views are needed for an unambiguous shape;
- the arrangement of the views in method E and method A, justified by the position of the solid in the quadrant and by the unfolding of the planes, and how you recognise the method on a drawing;
- the axes and scales of the isometric and the dimetric projection, and the derivation of the factor $k = \sqrt{\tfrac{2}{3}}$;
- why true dimensions in axonometry hold only along the axes.

### Task 1

A wedge-shaped stand is $a = 120\,\mathrm{mm}$ wide, $h = 60\,\mathrm{mm}$ high and $c = 80\,\mathrm{mm}$ deep. The back face is vertical, and the sloping face descends from the upper back edge to the lower front edge. (a) We draw the front view, the top view and the view from the left in method E with a spacing of $15\,\mathrm{mm}$. The drawing area of an A4 sheet in portrait orientation measures $180\,\mathrm{mm} \times 277\,\mathrm{mm}$. Does the group of views fit on it at a scale of $1 : 1$? What about at a scale of $1 : 2$? (b) In which view does the sloping edge have its true length, and what is it? (c) How long is the sloping edge in the picture in a simplified isometric projection, and how long in a dimetric projection (depth on the $42^\circ$ axis), both at a scale of $1 : 1$? The depth axis rises from the front edge towards the back.

**Rešitev:**

1. (a) Scale $1 : 1$: in the row are the front view and the side view, $B = a + d + c = 120 + 15 + 80 = 215\,\mathrm{mm}$. This is more than $180\,\mathrm{mm}$, so the group does not fit on the sheet.
2. Scale $1 : 2$: the dimensions of the solid on paper are $60$, $30$ and $40\,\mathrm{mm}$, and the spacing stays $15\,\mathrm{mm}$. $B = 60 + 15 + 40 = 115\,\mathrm{mm}$ and $H = 30 + 15 + 40 = 85\,\mathrm{mm}$. Both are less than $180\,\mathrm{mm}$ and $277\,\mathrm{mm}$, so the group fits on the sheet.
3. (b) The sloping edge lies in the plane of depth and height, which is parallel to the plane of the side view. It therefore has its true length in the side view, where it is the hypotenuse of a right-angled triangle with the shorter sides $c$ and $h$: $\sqrt{80^2 + 60^2} = \sqrt{10000} = 100\,\mathrm{mm}$. In the front view only its height $60\,\mathrm{mm}$ can be seen, in the top view only the depth $80\,\mathrm{mm}$.
4. (c) In an axonometric picture we get from the lower front corner to the upper back corner with two displacements along the axes: by the drawn depth $c'$ along the depth axis and by $h$ vertically upwards. The depth axis makes an angle $\varphi$ with the horizontal, so the displacements in the picture are $c'\cos\varphi$ horizontally and $h + c'\sin\varphi$ vertically. The length of the image of the edge is $\sqrt{c'^2 + h^2 + 2c'h\sin\varphi}$.
5. Simplified isometric projection: $c' = 80\,\mathrm{mm}$, $\varphi = 30^\circ$, $\sin 30^\circ = 0.5$. The length is $\sqrt{6400 + 3600 + 4800} = \sqrt{14800} \approx 121.7\,\mathrm{mm}$.
6. Dimetric projection: $c' = 0.5 \cdot 80 = 40\,\mathrm{mm}$, $\varphi = 42^\circ$, $\sin 42^\circ \approx 0.6691$. The length is $\sqrt{1600 + 3600 + 4800 \cdot 0.6691} \approx \sqrt{8411.8} \approx 91.7\,\mathrm{mm}$.
7. Answer: at a scale of $1 : 1$ the group does not fit on the sheet ($215\,\mathrm{mm} > 180\,\mathrm{mm}$), at a scale of $1 : 2$ it occupies $115\,\mathrm{mm} \times 85\,\mathrm{mm}$ and fits. The sloping edge is $100\,\mathrm{mm}$ long, and its true length is shown by the side view. In the isometric picture it measures approximately $121.7\,\mathrm{mm}$, in the dimetric one $91.7\,\mathrm{mm}$; neither is true, because the edge is not parallel to any axis.

### Task 2

State precisely how the top view and the view from the left are arranged relative to the front view in method E and in method A. Justify the arrangement by the position of the solid relative to the projection plane and by the unfolding of the planes. Also explain how the reader of a drawing finds out which method is used, and what happens if they overlook this.

**Rešitev:**

1. Method E (first quadrant): the top view lies below the front view, the view from the left to the right of the front view. Method A (third quadrant): the top view lies above the front view, the view from the left to the left of the front view.
2. Justification for E: the solid is between the observer and the plane, so the image falls on the plane behind the solid. The view from above falls on the horizontal plane below the solid, the view from the left on the side plane to the right of the solid. When we unfold the planes about the edges they share with the plane of the front view, the horizontal one rotates downwards and the side one to the right.
3. Justification for A: the plane is between the observer and the solid. The view from above is formed on the plane above the solid, the view from the left on the plane to the left of the solid. After unfolding, each view therefore lies on the side of the front view from which we are looking.
4. In both methods the shared dimensions remain aligned: the top view shares the width with the front view, the side view shares the height.
5. The method is given by the symbol of a truncated cone in the title block. Anyone who overlooks it interprets the view to the right of the front view as a view from the wrong side and makes a mirror-image solid.

### Task 3

Derive the shortening factor of the edges in an isometric projection and show that the images of three mutually perpendicular edges make angles of $120^\circ$. Then calculate how long an edge of length $50\,\mathrm{mm}$ is in the picture in the true and in the simplified isometric projection, and by what percentage the simplified picture is larger.

**Rešitev:**

1. In an isometric projection we look at a cube in the direction of its space diagonal. The unit vector of the viewing direction is $\tfrac{1}{\sqrt{3}}(1, 1, 1)$ and makes the same angle with all three edges.
2. The unit edge $(1, 0, 0)$ has the component $\tfrac{1}{\sqrt{3}}$ in the viewing direction. An orthographic projection keeps only the part perpendicular to the viewing direction, so the length of the image is $k = \sqrt{1 - \tfrac{1}{3}} = \sqrt{\tfrac{2}{3}} \approx 0.8165$. The same holds for the other two edges.
3. The angle between the images: we obtain the images of the edges $(1, 0, 0)$ and $(0, 1, 0)$ by subtracting from each its component in the viewing direction. Their dot product is $0 - \tfrac{1}{3} = -\tfrac{1}{3}$ and their lengths are $\sqrt{\tfrac{2}{3}}$. Therefore $\cos\gamma = \dfrac{-\tfrac{1}{3}}{\tfrac{2}{3}} = -\tfrac{1}{2}$ and $\gamma = 120^\circ$. By symmetry this holds for all three pairs.
4. True isometric projection: $0.8165 \cdot 50 \approx 40.8\,\mathrm{mm}$. Simplified ($k = 1$): $50\,\mathrm{mm}$.
5. Enlargement of the simplified picture: $\tfrac{1}{k} = \sqrt{\tfrac{3}{2}} \approx 1.225$, so it is larger by approximately $22.5\,\%$.
6. Answer: $k = \sqrt{\tfrac{2}{3}} \approx 0.82$, the axes make angles of $120^\circ$; in the picture the edge measures $40.8\,\mathrm{mm}$ and $50\,\mathrm{mm}$ respectively; the simplified isometric projection is about $22.5\,\%$ larger, but the shape is the same.

## Drugače: Na sliki

Imagine a transparent box with a solid floating inside it. An orthographic image of the solid falls on each wall of the box. Then you open the box out about the edges of the back wall, which carries the front view, and lay it flat. In method E you get this cross:

:::risba skica
opis: Arrangement of the six views in method E in the shape of a cross. In the middle row, from left to right, are the view from the right, the front view, the view from the left and the view from behind. Above the front view is the view from below, below the front view is the top view. Views in the same row are equally high, views in the same column equally wide.
območje: -0,3; -0,3 .. 23,8; 14,3
pravokotnik: 0; 5,5 .. 5; 8,5
pravokotnik: 5,5; 5,5 .. 11,5; 8,5 | debelo
pravokotnik: 12; 5,5 .. 17; 8,5
pravokotnik: 17,5; 5,5 .. 23,5; 8,5
pravokotnik: 5,5; 9 .. 11,5; 14
pravokotnik: 5,5; 0 .. 11,5; 5
napis: 2,5; 7 | from right | sredina
napis: 8,5; 7 | FRONT | sredina | debelo
napis: 14,5; 7 | from left | sredina
napis: 20,5; 7 | from behind | sredina
napis: 8,5; 11,5 | from below | sredina
napis: 8,5; 2,5 | TOP | sredina
:::

Notice three things. A view lies on the side *opposite* to the direction from which we are looking: the view from above is at the bottom. Views in the same row have the same height, those in the same column the same width. The view from behind can also be at the far left. In method A you unfold the walls towards yourself, so you mirror the cross: the view from above is at the top, the view from the left on the left.

## Drugače: Uporaba v stroki

Today a designer first makes a 3D model, and the modelling program derives the views from it. The program places the top view and the side view according to the method set in the drawing template. The decisions remain the designer's: which view is the front view, how many views are really needed, and whether the symbol in the title block is the right one.

A company that orders parts in Europe and in the USA receives drawings in both arrangements. A toolmaker who reads an American drawing of a housing according to method E makes a mirror-image injection mould; the mistake shows only with the first sample part. That is why the incoming inspection of drawings first checks the symbol of the arrangement.

Mechanical engineers use axonometry where the reader is not a draughtsman: in assembly instructions, in spare parts catalogues with exploded assemblies and in quotations. A drawing with views always goes to the workshop, because the operator and the inspector read true dimensions from it.

## Drugače: Bolj natančno

Why is $k \approx 0.82$ in an isometric projection? We look at a cube in the direction of its space diagonal, which makes the same angle with all three edges. The unit direction vector of the diagonal is $\tfrac{1}{\sqrt{3}}(1, 1, 1)$. The edge $(1, 0, 0)$ has the component $\tfrac{1}{\sqrt{3}}$ in the viewing direction, so the length of its projection is

$$k = \sqrt{1 - \tfrac{1}{3}} = \sqrt{\tfrac{2}{3}} \approx 0.82$$

The same holds for all three edges. The simplified isometric projection with $k = 1$ is therefore enlarged by the factor $\tfrac{1}{k} \approx 1.22$. The shape is the same, only the dimensions of the picture are not true.

## Preveri se

? Which statement about the main views is correct?
- The top view shows the width and height of the solid.
~ The width and height are shown by the front view. The top view looks from above, so it sees the width and depth.
+ The front view and the top view share the width.
- The side view and the front view share the depth.
~ The front view does not show the depth at all. The front view and the side view share the height.
> The front view shows the width and height, the top view the width and depth, so both share the width. That is why the top view is vertically aligned with the front view.

? A cube with edge $40\,\mathrm{mm}$ is drawn in a dimetric projection. How long is the drawn edge on the $42^\circ$ axis?
- $40\,\mathrm{mm}$
~ This holds for the $7^\circ$ axis or for the isometric projection. In the dimetric projection we halve the depth on the $42^\circ$ axis.
- $42\,\mathrm{mm}$
~ $42$ is the angle of the axis in degrees, not the scale. The scale on this axis is $\tfrac{1}{2}$.
+ $20\,\mathrm{mm}$
- $80\,\mathrm{mm}$
~ A scale of $1 : 2$ means dividing by $2$, not multiplying.
> The scale on the $42^\circ$ axis is $\tfrac{1}{2}$: $0.5 \cdot 40\,\mathrm{mm} = 20\,\mathrm{mm}$.

? A student draws the housing of a charger in method E. (1) He chooses the view that shows the socket as the front view. (2) He places the top view below the front view, aligned by width. (3) He places the view from the left to the left of the front view, at the same height. (4) He draws the hidden edge of the inner opening dashed. Which step is wrong?
- Step 1
~ The front view should show as much as possible about the shape, so the socket is a good choice.
- Step 2
~ In method E the top view really does lie below the front view and shares the width with it.
+ Step 3
- Step 4
~ According to the standard, hidden edges really are drawn with a dashed line.
> In method E the view from the left lies to the right of the front view, because the image falls on the plane behind the solid. It would be on the left in method A.

? What does an orthographic projection have that a photograph taken with a phone does not?
- It shows the depth of the solid in one picture.
~ Just the opposite: a single orthographic projection loses the depth, which is why we draw several views.
+ Two equally long edges parallel to the plane have equally long images, regardless of the distance.
- The rays converge at one point, so the picture is more natural.
~ This describes a photograph (a central projection), not an orthographic one.
> In an orthographic projection the rays are parallel, so the distance does not affect the size of the image. We can read true dimensions from the view.

? A supplier of housings from the USA sends a drawing on which the view from above is *above* the front view. What do you do?
- I reject the drawing, because the top view is in the wrong place.
~ The place is not wrong, it is just a different arrangement. The drawing may be perfectly correct.
- I interpret the view above the front view as the view from below, as in method E.
~ This is true only if the drawing uses method E. Such guessing leads to mirror-image products.
+ I check the symbol in the title block; it is probably method A, where the top view lies above the front view.
> The American method A places the top view above the front view. Which method a drawing uses is given by the symbol of a truncated cone in the title block.

:::simboli
a | width of the solid | | mm
h | height of the solid | | mm
c | depth of the solid | | mm
c' | drawn depth | | mm | in the dimetric projection $c' = \tfrac{1}{2} c$, in the simplified isometric projection $c' = c$
d | spacing between the views | | mm
B | width of the group of views or of the picture | | mm
H | height of the group of views or of the picture | | mm
k | shortening factor in the isometric projection | k = \sqrt{\tfrac{2}{3}} | – | simplified $k = 1$
:::
