---
izvirnik: c6e35572b663
naslov: Piramida je tretjina prizme
simulacija: telesa
moznosti: {"bodies": ["prizma", "valj", "piramida", "stozec", "krogla"]}
trajanje: 1:40
avtor: AI
stanje: pregledano
---

## 0:00

A regular square prism has a base edge of $a = 3$ and a height of $v = 4$. The base is a square with area $9$, so the volume is $V = 9 \cdot 4 = 36$.

- set: solid = prism
- set: n (vertices of the base) = 4
- set: a = 3
- set: v = 4

## 0:14

Let's replace it with a regular pyramid with the same base and height. Its volume is $V = \dfrac{9 \cdot 4}{3} = 12$, exactly one third of the volume of the prism.

- set: solid = pyramid

## 0:28

The same holds for round solids. A cylinder with radius $r = 2$ and height $v = 4$ has the volume $V = \pi r^2 v \approx 50.27$.

- set: solid = cylinder
- set: r = 2
- set: v = 4

## 0:40

A cone with the same $r$ and $v$ has the volume $V = \dfrac{\pi r^2 v}{3} \approx 16.76$, again one third of the volume of the cylinder.

- set: solid = cone
- set: r = 2
- set: v = 4

## 0:52

Let's show the net of the cone: at the bottom is a circle (the base), at the top a sector (the lateral surface) with radius $s = \sqrt{r^2 + v^2} \approx 4.47$. The area of the net is the surface area, $P = \pi r(r + s) \approx 40.67$.

- click: show the net

## 1:06

A sphere cannot be unfolded into a plane, so it has no net. For $r = 2$ its surface area is $P = 4\pi r^2 \approx 50.27$ and its volume $V = \dfrac{4\pi r^3}{3} \approx 33.51$.

- click: show the net
- set: solid = sphere
- set: r = 2

## 1:20

Rule: a prism and a cylinder have $V = S\,v$, and a pyramid and a cone with the same base and height a third of that, $V = \dfrac{S\,v}{3}$. The surface area is the sum of the areas of all the boundary surfaces.
