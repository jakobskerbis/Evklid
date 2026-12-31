---
izvirnik: fd3798b686cd
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a computer shop you buy a memory module. The shop assistant gives it to you in a silvery bag and warns you: “Don't open it until you have touched the computer case. A spark you don't even feel can destroy the chip.” The bag has a thin metal layer, so it conducts.

Something does not add up here: if you hold a conducting bag with a charged hand, the charge should flow along it to the chip. So why a conducting bag and not a plastic one?

The answer is surprising: **precisely because charge moves freely through metal**, the field inside a closed metal shell is zero.

## Razlaga

**1. One calculation to begin with.** The charges $e_1 = +4\,\mathrm{nAs}$ and $e_2 = -4\,\mathrm{nAs}$ are $6\,\mathrm{cm}$ apart. What is the field strength at the point M in the middle? Each charge is $3\,\mathrm{cm}$ from M, so by the formula for a point charge each creates the field

$$E_1 = 9.0 \cdot 10^9 \cdot \frac{4 \cdot 10^{-9}}{0.03^2}\,\mathrm{N/As}$$

$$E_1 = 4 \cdot 10^4\,\mathrm{N/As}$$

Now the directions: the field of the positive charge points away from it, towards $e_2$; the field of the negative charge points towards it, again towards $e_2$. The arrows add up, so the field strength at M is $8 \cdot 10^4\,\mathrm{N/As}$, from the positive towards the negative charge.

:::premisli
Let the second charge be positive too, $e_2 = +4\,\mathrm{nAs}$. Predict the field strength at M.
---
Zero. Each charge still gives $4 \cdot 10^4\,\mathrm{N/As}$, but the field of the second one now points away from it, towards $e_1$. The arrows are equally long and opposite, so they cancel out.
:::

**2. Field of several charges (advanced topic, Matura Paper 2).** Each charge creates its own field as if the others were not there. The field at a point is the **vector sum** of the contributions (the **principle of superposition**):

$$\vec{E} = \vec{E}_1 + \vec{E}_2 + \ldots$$

This holds because forces add up as vectors. On the line joining the charges all the arrows lie on the same line and you add them with signs, as at M. Off this line you use components:

1. the magnitude of each contribution: $E_i = e_i/(4\pi\varepsilon_0 r_i^2)$;
2. the direction: away from a positive charge, towards a negative one;
3. resolve the arrow into $x$ and $y$ components with a sign;
4. add the $x$ components separately and the $y$ components separately;
5. the magnitude of the sum by Pythagoras' theorem:

$$E = \sqrt{E_x^2 + E_y^2}$$

:::risba skica
opis: A charge of +4 nAs at point A on the left and a charge of −4 nAs at point B on the right, 6 cm apart. Point P lies 4 cm above the midpoint between them, 5 cm from each charge. From P the arrow E₁ points obliquely up and to the right, away from A, and an equally long arrow E₂ points obliquely down and to the right, towards B. The dashed lines complete the parallelogram; its diagonal is the thick arrow E, horizontally to the right, parallel to AB.
območje: -4; -1 .. 4; 6,4
črta: -3; 0 -> 0; 4 | siva črtkano
črta: 3; 0 -> 0; 4 | siva črtkano
krog: -3; 0 | 0,3 | oranžna
napis: -3; 0 | + | sredina | debelo
krog: 3; 0 | 0,3 | modra
napis: 3; 0 | − | sredina | debelo
napis: -3; -0,4 | A | pod
napis: 3; -0,4 | B | pod
točka: 0; 4 | P | levo
puščica: 0; 4 -> 1,2; 5,6 | E_1 | nad | oranžna
puščica: 0; 4 -> 1,2; 2,4 | E_2 | pod | modra
črta: 1,2; 5,6 -> 2,4; 4 | siva črtkano
črta: 1,2; 2,4 -> 2,4; 4 | siva črtkano
puščica: 0; 4 -> 2,4; 4 | | | debelo
napis: 2,6; 4 | E | desno
podnapis: The vertical components of E₁ and E₂ cancel out, the horizontal ones add up.
:::

We calculate the numbers for this picture in Example 2. In the simulation “Field of two charges” below, choose “+ and +” and find the point where the arrow of the force on the test charge vanishes.

**3. Field of a charged plate (advanced topic, Matura Paper 2).** Let the charge be spread evenly over a large plate. Every bit of charge has a partner, symmetric about the perpendicular from the point to the plate; their contributions parallel to the plate cancel out. So the field lines come out of the plate perpendicularly, parallel to each other and on both sides.

From the lesson Electric field you know that the field strength is proportional to the density of the field lines and that “$e/\varepsilon_0$ field lines” come out of a charge $e$. In a capacitor all of them went through the area $S$ between the plates. A single plate sends them to both sides, through a total area $2S$:

$$E = \frac{e}{2\varepsilon_0 S}$$

There is no distance in the formula: parallel field lines do not spread apart, so the field does not weaken as long as the point is close to the plate compared with its size.

:::risba skica
opis: A vertical positively charged plate in the middle. On each side there are two arrows pointing away from the plate, one near and one far, all equally long and labelled E.
območje: 0; 0 .. 8; 5
črta: 4; 0,4 -> 4; 4,6 | oranžna debelo
napis: 4; 0,9 | + | sredina | debelo
napis: 4; 2,5 | + | sredina | debelo
napis: 4; 4,1 | + | sredina | debelo
puščica: 4,3; 3,3 -> 5,5; 3,3 | E | nad | modra
puščica: 6,3; 1,7 -> 7,5; 1,7 | E | nad | modra
puščica: 3,7; 3,3 -> 2,5; 3,3 | E | nad | modra
puščica: 1,7; 1,7 -> 0,5; 1,7 | E | nad | modra
podnapis: Close to the plate and further away from it the field is the same: the field of an extended plate is uniform.
:::

Take **two parallel plates** with charges $+e$ and $-e$. The field of the positive one points away from it, the field of the negative one towards it. Between the plates they point in the same direction and add up to $e/(\varepsilon_0 S)$, the capacitor formula. Outside they are opposite and cancel out.

:::risba skica
opis: The positive plate on the left, the negative one on the right. The top row of arrows is the field E₁ of the positive plate: to the left of it, it points left; between the plates and to the right, it points right. The middle row is the field E₂ of the negative plate: on the left and between the plates it points right, to the right of the negative plate it points left. At the bottom is the sum: outside the plates E = 0, between the plates an arrow twice as long to the right.
območje: 0; 0 .. 10; 6
črta: 3; 0,6 -> 3; 5,4 | debelo
črta: 7; 0,6 -> 7; 5,4 | debelo
napis: 3; 5,7 | + | sredina | debelo
napis: 7; 5,7 | − | sredina | debelo
puščica: 2,6; 4,6 -> 1; 4,6 | E_1 | nad | oranžna
puščica: 3,4; 4,6 -> 5; 4,6 | E_1 | nad | oranžna
puščica: 7,4; 4,6 -> 9; 4,6 | E_1 | nad | oranžna
puščica: 1; 3,4 -> 2,6; 3,4 | E_2 | nad | modra
puščica: 3,4; 3,4 -> 5; 3,4 | E_2 | nad | modra
puščica: 9; 3,4 -> 7,4; 3,4 | E_2 | nad | modra
napis: 1,5; 1,6 | E = 0 | sredina
puščica: 3,4; 1,6 -> 6,6; 1,6 | E | nad | debelo
napis: 8,5; 1,6 | E = 0 | sredina
podnapis: Between the plates the fields add up, outside they cancel out.
:::

**4. Equipotential surfaces (advanced topic, Matura Paper 2).** On an **equipotential surface** all points have the same voltage relative to a chosen zero. The voltage between any two of its points is zero, so the field does no work when a charge moves along the surface: $A_e = eU = 0$. But the force does act; the work is zero only if the force is perpendicular to every displacement along the surface. That is why **field lines are everywhere perpendicular to equipotential surfaces.**

In a uniform field the surfaces are planes parallel to the plates. Because $U = Ed$, they are equally spaced for equal steps of voltage.

:::risba skica
opis: Two vertical plates, the left one positive at 12 V relative to the right one, the right one negative at 0 V. At the top and bottom horizontal field lines to the right. Three vertical dashed lines are equipotential surfaces at 9 V, 6 V and 3 V. Next to the middle one a thick arrow points up: a displacement along the surface, during which the field does no work.
območje: 0; 0 .. 8; 5,6
črta: 1; 0,4 -> 1; 4,6 | debelo
črta: 7; 0,4 -> 7; 4,6 | debelo
puščica: 1,1; 0,8 -> 6,9; 0,8 | | | modra
puščica: 1,1; 4,2 -> 6,9; 4,2 | | | modra
črta: 2,5; 0,4 -> 2,5; 4,6 | siva črtkano
črta: 4; 0,4 -> 4; 4,6 | siva črtkano
črta: 5,5; 0,4 -> 5,5; 4,6 | siva črtkano
puščica: 4; 1,6 -> 4; 3,4 | A_e = 0 | desno | oranžna debelo
napis: 1; 5,1 | (+) 12 V | sredina
napis: 2,5; 5,1 | 9 V | sredina
napis: 4; 5,1 | 6 V | sredina
napis: 5,5; 5,1 | 3 V | sredina
napis: 7; 5,1 | (−) 0 V | sredina
podnapis: Equipotential planes are perpendicular to the field lines; the field does no work during displacement along them.
:::

For a point charge the field lines are rays, so the surfaces are **spheres** centred on the charge. Displacement along a sphere is perpendicular to the force, which acts along the radius. Close to the charge the spheres are denser: the field there is stronger, so you reach the same step of voltage $U \approx E\,\Delta r$ over a shorter distance.

:::risba skica
opis: A positive point charge in the middle, with eight field lines going outwards from it. Around it three dashed circles with radii R, R/2 and R/3: equipotential surfaces in cross-section. The voltage between neighbouring circles is the same, so the circles are denser closer to the charge. The field lines cross the circles at right angles.
območje: -3,4; -3,4 .. 3,4; 3,4
črta: 3; 0 -> 2,95; 0,52 -> 2,82; 1,03 -> 2,6; 1,5 -> 2,3; 1,93 -> 1,93; 2,3 -> 1,5; 2,6 -> 1,03; 2,82 -> 0,52; 2,95 -> 0; 3 -> -0,52; 2,95 -> -1,03; 2,82 -> -1,5; 2,6 -> -1,93; 2,3 -> -2,3; 1,93 -> -2,6; 1,5 -> -2,82; 1,03 -> -2,95; 0,52 -> -3; 0 -> -2,95; -0,52 -> -2,82; -1,03 -> -2,6; -1,5 -> -2,3; -1,93 -> -1,93; -2,3 -> -1,5; -2,6 -> -1,03; -2,82 -> -0,52; -2,95 -> 0; -3 -> 0,52; -2,95 -> 1,03; -2,82 -> 1,5; -2,6 -> 1,93; -2,3 -> 2,3; -1,93 -> 2,6; -1,5 -> 2,82; -1,03 -> 2,95; -0,52 -> 3; 0 | siva črtkano
črta: 1,5; 0 -> 1,48; 0,26 -> 1,41; 0,51 -> 1,3; 0,75 -> 1,15; 0,96 -> 0,96; 1,15 -> 0,75; 1,3 -> 0,51; 1,41 -> 0,26; 1,48 -> 0; 1,5 -> -0,26; 1,48 -> -0,51; 1,41 -> -0,75; 1,3 -> -0,96; 1,15 -> -1,15; 0,96 -> -1,3; 0,75 -> -1,41; 0,51 -> -1,48; 0,26 -> -1,5; 0 -> -1,48; -0,26 -> -1,41; -0,51 -> -1,3; -0,75 -> -1,15; -0,96 -> -0,96; -1,15 -> -0,75; -1,3 -> -0,51; -1,41 -> -0,26; -1,48 -> 0; -1,5 -> 0,26; -1,48 -> 0,51; -1,41 -> 0,75; -1,3 -> 0,96; -1,15 -> 1,15; -0,96 -> 1,3; -0,75 -> 1,41; -0,51 -> 1,48; -0,26 -> 1,5; 0 | siva črtkano
črta: 1; 0 -> 0,97; 0,26 -> 0,87; 0,5 -> 0,71; 0,71 -> 0,5; 0,87 -> 0,26; 0,97 -> 0; 1 -> -0,26; 0,97 -> -0,5; 0,87 -> -0,71; 0,71 -> -0,87; 0,5 -> -0,97; 0,26 -> -1; 0 -> -0,97; -0,26 -> -0,87; -0,5 -> -0,71; -0,71 -> -0,5; -0,87 -> -0,26; -0,97 -> 0; -1 -> 0,26; -0,97 -> 0,5; -0,87 -> 0,71; -0,71 -> 0,87; -0,5 -> 0,97; -0,26 -> 1; 0 | siva črtkano
puščica: 0,35; 0 -> 3,3; 0 | | | modra
puščica: 0,25; 0,25 -> 2,33; 2,33 | | | modra
puščica: 0; 0,35 -> 0; 3,3 | | | modra
puščica: -0,25; 0,25 -> -2,33; 2,33 | | | modra
puščica: -0,35; 0 -> -3,3; 0 | | | modra
puščica: -0,25; -0,25 -> -2,33; -2,33 | | | modra
puščica: 0; -0,35 -> 0; -3,3 | | | modra
puščica: 0,25; -0,25 -> 2,33; -2,33 | | | modra
napis: 0; 0 | + | sredina | debelo
napis: 2,77; 1,15 | R | desno
napis: 1,39; -0,57 | R/2 | desno
napis: -0,92; 0,38 | R/3 | levo
podnapis: The equipotential surfaces of a point charge are spheres; the field lines cross them at right angles.
:::

In the simulation “3D: Equipotential surfaces of a point charge” below, rotate the view and check that the surfaces are spheres. Increase the charge: the shape stays the same, while the voltage between neighbouring surfaces ($\Delta V$ in the readout) grows.

**5. Conductors and insulators.** In a metal every atom gives up one or two outer electrons to a common “sea”. These **free electrons** move throughout the piece, while the ions stay in their places. A substance with free charge carriers is a **conductor**. Excess charge in it repels itself and spreads apart as far as it can: it **collects on the surface**.

In an **insulator** (plastic, glass, dry air) the electrons are bound to the atoms, so charge stays where it was produced. In a field the electron cloud of each molecule shifts slightly, and polar molecules (water) rotate. The molecules become tiny **dipoles** (one end slightly positive, the other negative). On the surface of an insulator next to a charged body a thin layer of opposite charge therefore appears, and on the far surface a layer of like charge. This is **polarisation of a dielectric**; the field inside weakens, but not to zero. That is why a charged comb attracts bits of paper: the opposite charge is closer to the comb than the like charge.

**6. Electrostatic induction in a metal.** You bring a positive rod close to a neutral piece of metal. The free electrons move towards the rod: the near side becomes negative, the far side, where electrons are missing, positive. Nothing passes over from the rod, and the metal stays neutral. This is **electrostatic induction** (in Slovenian *influenca*, which gives the constant $\varepsilon_0$ its Slovenian name).

The charges separated in this way, the **induced** charges, create a field that points opposite to the external one inside the metal. Electrons flow until the fields cancel out, otherwise a force would still act on them. In equilibrium (which is reached in an instant):

- **inside a conductor $E = 0$;**
- excess and induced charge is only on the surface;
- there is no voltage between any two points of the conductor, so the surface is an equipotential surface and the field lines are perpendicular to it.

:::risba skica
opis: On the left a positively charged rod, on the right a neutral metal block. On its left side, closer to the rod, there are three minuses, on the right three pluses. Three field lines go from the rod to the left face of the block, and three field lines go on to the right from its right face. Inside the block it says E = 0.
območje: 0; 0 .. 10; 5
pravokotnik: 0,4; 0,8 .. 1,4; 4,2 | oranžna
napis: 0,9; 1,5 | + | sredina | debelo
napis: 0,9; 2,5 | + | sredina | debelo
napis: 0,9; 3,5 | + | sredina | debelo
napis: 0,9; 4,6 | rod | sredina
pravokotnik: 4; 0,8 .. 8; 4,2 | siva
napis: 4,35; 1,5 | − | sredina | debelo
napis: 4,35; 2,5 | − | sredina | debelo
napis: 4,35; 3,5 | − | sredina | debelo
napis: 7,65; 1,5 | + | sredina | debelo
napis: 7,65; 2,5 | + | sredina | debelo
napis: 7,65; 3,5 | + | sredina | debelo
napis: 6; 2,5 | E = 0 | sredina
napis: 6; 4,6 | metal | sredina
puščica: 1,5; 1,5 -> 3,9; 1,5 | | | modra
puščica: 1,5; 2,5 -> 3,9; 2,5 | | | modra
puščica: 1,5; 3,5 -> 3,9; 3,5 | | | modra
puščica: 8,1; 1,5 -> 9,7; 1,5 | | | modra
puščica: 8,1; 2,5 -> 9,7; 2,5 | | | modra
puščica: 8,1; 3,5 -> 9,7; 3,5 | | | modra
podnapis: The free electrons have moved towards the rod; in the metal the external and the induced field cancel out.
:::

In a cavity inside a metal the field is zero too, if there are no charges in it. A closed metal shell or a dense mesh is a **Faraday cage**. The puzzle from the introduction is solved: the charge from your hand stays on the outside of the bag, and its field does not reach the chip. The body of a car protects you in the same way during a thunderstorm.

**7. An electroscope** shows whether a body has a charge. A vertical metal rod has a knob at the top and two light leaves at the bottom; an insulator holds it in its case.

- **By contact:** a charged rod touches the knob, and part of the charge spreads over the metal down to the leaves. The leaves have a charge of the same sign as the rod, repel each other and stay apart.
- **By induction:** you only bring the rod close. A positive rod attracts electrons into the knob, the leaves are left positive and move apart. When you take the rod away, they collapse.

You charge it permanently by induction by touching the knob with your finger while the rod is close, thereby **earthing** it (connecting it to the ground): electrons attracted by the rod flow in from your body, and the leaves collapse. You take your finger away, then the rod. The extra electrons stay and also spread over the leaves, which move apart again: the electroscope is charged **oppositely** to the rod. The distance between the leaves tells us how much charge is on them, but not its sign.

:::risba skica
opis: An electroscope in a case: at the top a metal knob, from it a vertical rod through the lid, at the bottom two leaves standing apart. To the left of the knob is a positively charged rod that does not touch it. There is a minus on the knob, and a plus on both leaves.
območje: 0; 0 .. 8; 7
pravokotnik: 3,2; 0,2 .. 6,8; 4 | siva
pravokotnik: 0,3; 5,1 .. 3,6; 5,7 | oranžna
napis: 0,9; 5,4 | + | sredina | debelo
napis: 1,9; 5,4 | + | sredina | debelo
napis: 2,9; 5,4 | + | sredina | debelo
napis: 1,95; 5,9 | charged rod | nad
krog: 5; 5,4 | 0,45 | siva
napis: 5; 5,4 | − | sredina | debelo
napis: 5,6; 5,4 | knob | desno
črta: 5; 4,95 -> 5; 1,8 | debelo
črta: 5; 1,8 -> 4,2; 0,6 | debelo
črta: 5; 1,8 -> 5,8; 0,6 | debelo
napis: 4,1; 1,4 | + | sredina | debelo
napis: 5,9; 1,4 | + | sredina | debelo
napis: 6,1; 2,6 | leaves | sredina
podnapis: Electrons have moved into the knob; the leaves are left positive and repel each other.
:::

:::premisli
You bring a negative rod close to the knob of a neutral electroscope without touching it. What do the leaves do and what charge do they have?
---
They move apart and are negative. The rod pushes free electrons from the knob downwards, and the knob is positive. When you take the rod away, the leaves collapse.
:::

## Rešeni primeri

### Example 1: a point on the line joining the charges

Ball A has a charge of $+8\,\mathrm{nAs}$, ball B a charge of $-2\,\mathrm{nAs}$, $10\,\mathrm{cm}$ to the right of A. What is the field strength at the point P on the line joining them, $5\,\mathrm{cm}$ to the right of B, and where does it point?

**Podatki:** $e_1 = 8 \cdot 10^{-9}\,\mathrm{As}$ (positive), $e_2 = 2 \cdot 10^{-9}\,\mathrm{As}$ (negative), $\overline{AB} = 10\,\mathrm{cm}$, $\overline{BP} = 5\,\mathrm{cm}$, $1/(4\pi\varepsilon_0) = 9.0 \cdot 10^9\,\mathrm{N\,m^2/(As)^2}$
**Iščemo:** field strength $E$ at P and its direction

:::formula
$$E_i = \frac{e_i}{4\pi\varepsilon_0 r_i^2}$$

On the line joining the charges: $E_x = E_{1x} + E_{2x}$
:::

**Rešitev:**

1. Distances to P: $r_1 = 0.15\,\mathrm{m}$ (that is $10\,\mathrm{cm} + 5\,\mathrm{cm}$) and $r_2 = 0.05\,\mathrm{m}$.
2. A is positive, so $E_1$ points away from A, to the right:

   $$E_1 = 9.0 \cdot 10^9 \cdot \frac{8 \cdot 10^{-9}}{0.15^2}$$

   $$E_1 = 3200\,\mathrm{N/As}$$
3. B is negative, so $E_2$ points towards B, to the left:

   $$E_2 = 9.0 \cdot 10^9 \cdot \frac{2 \cdot 10^{-9}}{0.05^2}$$

   $$E_2 = 7200\,\mathrm{N/As}$$
4. With the $x$ axis to the right, we add with signs: $E_x = 3200 - 7200 = -4000$, in $\mathrm{N/As}$.
5. Answer: at P the field strength is $4.0 \cdot 10^3\,\mathrm{N/As}$, to the left, towards the charges. The nearer B prevails even though its charge is four times smaller, because the distance appears squared.

### Example 2: a point off the line joining the charges

The charges from section 1, $e_1 = +4\,\mathrm{nAs}$ at A and $e_2 = -4\,\mathrm{nAs}$ at B, are $6\,\mathrm{cm}$ apart. Point P lies $4\,\mathrm{cm}$ above the midpoint of AB (picture in section 2). What is the field strength at P?

**Podatki:** $e_1 = 4 \cdot 10^{-9}\,\mathrm{As}$ (positive), $e_2 = 4 \cdot 10^{-9}\,\mathrm{As}$ (negative), $\overline{AB} = 6\,\mathrm{cm}$, $h = 4\,\mathrm{cm}$, $1/(4\pi\varepsilon_0) = 9.0 \cdot 10^9\,\mathrm{N\,m^2/(As)^2}$
**Iščemo:** magnitude and direction of the field strength $E$ at P

:::formula
$$r = \sqrt{(\overline{AB}/2)^2 + h^2}$$

$$E_i = \frac{e_i}{4\pi\varepsilon_0 r^2}$$

$$E = \sqrt{E_x^2 + E_y^2}$$
:::

**Rešitev:**

1. The origin is at the midpoint of AB, the $x$ axis to the right, $y$ upwards: A $(-3, 0)$, B $(3, 0)$, P $(0, 4)$, in centimetres.
2. Distance to both charges:

   $$r = \sqrt{3^2 + 4^2}\,\mathrm{cm} = 5\,\mathrm{cm}$$
3. The charges are equal in size and equally far away, so $E_1 = E_2$:

   $$E_1 = 9.0 \cdot 10^9 \cdot \frac{4 \cdot 10^{-9}}{0.05^2}$$

   $$E_1 = 14400\,\mathrm{N/As}$$
4. $E_1$ points from A towards P: over $5\,\mathrm{cm}$ of path it goes $3\,\mathrm{cm}$ to the right and $4\,\mathrm{cm}$ up, so the fractions are $3/5$ and $4/5$: $E_{1x} = 14400 \cdot 0.6 = 8640$, $E_{1y} = 14400 \cdot 0.8 = 11520$, in $\mathrm{N/As}$.
5. $E_2$ points from P towards B, $3$ to the right and $4$ down: $E_{2x} = 8640\,\mathrm{N/As}$, $E_{2y} = -11520\,\mathrm{N/As}$.
6. Sum: $E_x = 8640 + 8640 = 17280$, $E_y = 11520 - 11520 = 0$, so $E = 17280\,\mathrm{N/As}$.
7. Answer: the field strength at P is approximately $1.7 \cdot 10^4\,\mathrm{N/As}$, parallel to AB, from the positive towards the negative charge.

### Example 3: plastic sheeting from the shop

While covering furniture, you separate two layers of plastic sheeting stuck together, measuring $2.0\,\mathrm{m} \times 1.5\,\mathrm{m}$. Each gets a charge of $0.50\,\mu\mathrm{As}$, one positive, the other negative, evenly distributed. What is the field strength near the middle of one layer when the other is far away? What are the field strength and the voltage when you hold the layers parallel, $4.0\,\mathrm{cm}$ apart?

**Podatki:** $a = 2.0\,\mathrm{m}$, $b = 1.5\,\mathrm{m}$, $e = 5.0 \cdot 10^{-7}\,\mathrm{As}$ (on each layer), $d = 0.040\,\mathrm{m}$, $\varepsilon_0 = 8.85 \cdot 10^{-12}\,\mathrm{As/(V\,m)}$
**Iščemo:** field strength $E_1$ of one layer, field strength $E$ between the layers and outside, voltage $U$

:::formula
$$E_1 = \frac{e}{2\varepsilon_0 S}$$

Between the layers $E = e/(\varepsilon_0 S)$, voltage $U = E d$.
:::

**Rešitev:**

1. Area: $S = 2.0\,\mathrm{m} \cdot 1.5\,\mathrm{m} = 3.0\,\mathrm{m^2}$.
2. One layer, field on both sides perpendicular to the sheeting:

   $$E_1 = \frac{5.0 \cdot 10^{-7}}{2 \cdot 8.85 \cdot 10^{-12} \cdot 3.0}$$

   $$E_1 \approx 9.4 \cdot 10^3\,\mathrm{V/m}$$

   The formula holds because the sheeting is large compared with the distance to the point.
3. The layers together: between them the fields add up, $E = 2E_1 \approx 1.88 \cdot 10^4\,\mathrm{V/m}$; outside $E = 0$.
4. The field between the layers is uniform:

   $$U = 1.88 \cdot 10^4\,\mathrm{V/m} \cdot 0.040\,\mathrm{m}$$

   $$U \approx 750\,\mathrm{V}$$
5. Answer: near the middle of one layer the field strength is about $9.4 \cdot 10^3\,\mathrm{V/m}$, between the layers about $1.9 \cdot 10^4\,\mathrm{V/m}$, outside zero, and the voltage is about $750\,\mathrm{V}$.

### Example 4 – now it's your turn

The arrangement from Example 2, except that now $e_2 = +4\,\mathrm{nAs}$. What is the field strength at P and where does it point?

**Podatki:** $e_1 = e_2 = 4 \cdot 10^{-9}\,\mathrm{As}$ (both positive), $\overline{AB} = 6\,\mathrm{cm}$, $h = 4\,\mathrm{cm}$, $1/(4\pi\varepsilon_0) = 9.0 \cdot 10^9\,\mathrm{N\,m^2/(As)^2}$
**Iščemo:** magnitude and direction of the field strength $E$ at P

:::formula
$$E_i = \frac{e_i}{4\pi\varepsilon_0 r^2}$$

$$E = \sqrt{E_x^2 + E_y^2}$$
:::

**Rešitev:**

1. As in Example 2: $E_1 = E_2 = 14400\,\mathrm{N/As}$, $E_{1x} = 8640\,\mathrm{N/As}$, $E_{1y} = 11520\,\mathrm{N/As}$.
2. $E_2$ now points from B towards P: $3$ to the left and $4$ up. Write down the components, add them to the components of $E_1$ and calculate the magnitude.

:::premisli
What is $E$ and where does it point?
---
$E_{2x} = -8640\,\mathrm{N/As}$, $E_{2y} = 11520\,\mathrm{N/As}$. So $E_x = 0$ and $E_y = 23040\,\mathrm{N/As}$: the field strength is approximately $2.3 \cdot 10^4\,\mathrm{N/As}$, vertically upwards, away from both charges.
:::

## Pogoste napake

- **Adding field strengths like numbers.** “$14400 + 14400 = 28800\,\mathrm{N/As}$.” The sum of two equally long arrows can be anything between zero and twice their length. First draw the directions, then add the components.
- **Direction from the sign in the formula.** At the midpoint between $+e$ and $-e$ a pupil subtracts and gets zero, although both fields point towards the negative charge. Calculate the magnitude with the magnitude of the charge, and determine the direction with a sketch.
- **A single plate as a capacitor.** For one plate you write $e/(\varepsilon_0 S)$ or think that the field falls with distance. A single plate sends field lines to both sides, so it is $e/(2\varepsilon_0 S)$, regardless of the distance.
- **Induction as a transfer of charge.** In induction nothing passes over; the electrons are only rearranged and the metal stays neutral. It gets a charge only if you connect it to the ground during induction.
- **There is no force on an equipotential surface.** A force does act, but perpendicularly to the surface, so it does no work during displacement along it.

## Povzetek

- **The field of several charges** is the vector sum of the contributions; off the line joining the charges you add components:
$$E = \sqrt{E_x^2 + E_y^2}$$
- **An extended charged plate:** a uniform field on both sides, independent of distance:
$$E = \frac{e}{2\varepsilon_0 S}$$
- **Two oppositely charged plates:** between them $E = e/(\varepsilon_0 S)$, outside zero.
- **Equipotential surfaces** are perpendicular to the field lines, and the field does no work along them: planes in a uniform field, spheres around a point charge.
- **A conductor** has free electrons, and excess charge is on its surface; **an insulator** becomes polarised in a field.
- **Induction:** the electrons rearrange themselves until $E = 0$ in the metal (Faraday cage).
- **An electroscope** charged by contact gets a charge of the same sign as the rod; charged by induction and earthing, of the opposite sign.

## Drugače: Z analogijo

**A tray of water.** Free electrons are like water in a shallow tray. When you tilt the tray, the water flows to the lower edge and collects there until the surface is horizontal again. The tilt is the external field, the accumulated water the induced charge, and the horizontal surface the equilibrium with no field in the metal.

**The shop ceiling.** A single bulb at twice the distance gives a quarter of the illumination, like the field of a point charge. But in a large shop there are lights all over the ceiling. When you climb a ladder closer to the ceiling with a sheet of paper, the sheet is lit almost equally: the lights above you are closer, but the more distant ones shine on it more and more from the side. It is the same near a charged plate.

## Drugače: Bolj natančno

**The radii $R$, $R/2$, $R/3$** (additional explanation; you do not need it for the problems in this lesson). The field weakens with distance, so $U = Ed$ is not enough here; a calculation with an integral gives the voltage between a point at distance $r$ from a point charge and a very distant point as $e/(4\pi\varepsilon_0 r)$. On the spheres $R$, $R/2$ and $R/3$ this voltage is proportional to $1/R$, $2/R$ and $3/R$, so the steps between neighbouring spheres are equal.

## Preveri se

? The shop assistant says that the memory bag is “conducting”. What does this mean for its metal layer?
+ It contains free electrons that can move throughout the layer.
- Metal has more electrons than plastic.
~ Every substance has electrons. The difference is whether they are bound to atoms or free.
- Charge stays where the hand touches the bag.
~ This is how an insulator behaves. On a conductor the charge spreads over the surface.
- There are no charges in a metal, so a field cannot pass through it.
~ A metal is full of ions and free electrons. It shields precisely because the electrons move.
> A conductor has free charge carriers; in a metal these are electrons that are not bound to an individual atom.

? You place a neutral metal sphere in the uniform field of a capacitor and wait for the charges to settle. What is true?
- The field in the sphere is equal to the external one.
~ The free electrons move in the field, and their field cancels the external field in the sphere.
- The sphere gets a negative charge from the plate.
~ The sphere does not touch the plates. In induction the electrons are only rearranged.
+ The side facing the positive plate is negative, the opposite side positive; the field in the sphere is zero.
- The field in the sphere is stronger than the external one.
~ The field of the induced charges in the sphere points opposite to the external one, so it cancels it.
> Electrons move as long as there is any field in the metal. In equilibrium $E = 0$ in the metal, and the sphere stays neutral.

? You want to charge an electroscope permanently by induction with a positive rod. Put the steps in order.
1. You bring the rod close to the knob without touching it.
2. You touch the knob with your finger.
3. You take your finger off the knob.
4. You move the rod away.
> Electrons attracted by the rod flow in through your finger. You take your finger away before the rod, otherwise the electrons would flow out. In the end the electroscope is negative.

? The picture shows the field lines of a positive point charge and two equipotential surfaces (dashed circles). In which displacement of a test charge does the field do no work?
:::risba skica
opis: A positive charge in the middle, with six field lines going outwards from it. Around it two dashed circles, a larger and a smaller one. Points A and B are on the larger circle, A at the top right, B at the top left. Point C is on the smaller circle on the same field line as A. Point D is on the smaller circle vertically below the charge.
območje: -3; -3 .. 3; 3
črta: 2,4; 0 -> 2,36; 0,42 -> 2,26; 0,82 -> 2,08; 1,2 -> 1,84; 1,54 -> 1,54; 1,84 -> 1,2; 2,08 -> 0,82; 2,26 -> 0,42; 2,36 -> 0; 2,4 -> -0,42; 2,36 -> -0,82; 2,26 -> -1,2; 2,08 -> -1,54; 1,84 -> -1,84; 1,54 -> -2,08; 1,2 -> -2,26; 0,82 -> -2,36; 0,42 -> -2,4; 0 -> -2,36; -0,42 -> -2,26; -0,82 -> -2,08; -1,2 -> -1,84; -1,54 -> -1,54; -1,84 -> -1,2; -2,08 -> -0,82; -2,26 -> -0,42; -2,36 -> 0; -2,4 -> 0,42; -2,36 -> 0,82; -2,26 -> 1,2; -2,08 -> 1,54; -1,84 -> 1,84; -1,54 -> 2,08; -1,2 -> 2,26; -0,82 -> 2,36; -0,42 -> 2,4; 0 | siva črtkano
črta: 1,2; 0 -> 1,16; 0,31 -> 1,04; 0,6 -> 0,85; 0,85 -> 0,6; 1,04 -> 0,31; 1,16 -> 0; 1,2 -> -0,31; 1,16 -> -0,6; 1,04 -> -0,85; 0,85 -> -1,04; 0,6 -> -1,16; 0,31 -> -1,2; 0 -> -1,16; -0,31 -> -1,04; -0,6 -> -0,85; -0,85 -> -0,6; -1,04 -> -0,31; -1,16 -> 0; -1,2 -> 0,31; -1,16 -> 0,6; -1,04 -> 0,85; -0,85 -> 1,04; -0,6 -> 1,16; -0,31 -> 1,2; 0 | siva črtkano
puščica: 0,3; 0,18 -> 2,51; 1,45 | | | modra
puščica: 0; 0,35 -> 0; 2,9 | | | modra
puščica: -0,3; 0,18 -> -2,51; 1,45 | | | modra
puščica: -0,3; -0,18 -> -2,51; -1,45 | | | modra
puščica: 0; -0,35 -> 0; -2,9 | | | modra
puščica: 0,3; -0,18 -> 2,51; -1,45 | | | modra
napis: 0; 0 | + | sredina | debelo
točka: 2,08; 1,2 | A | pod desno
točka: -2,08; 1,2 | B | pod levo
točka: 1,04; 0,6 | C | pod desno
točka: 0; -1,2 | D | levo
:::
+ from A to B
- from A to C
~ A and C are on the same field line, and the displacement is parallel to the force. C is on the other equipotential surface, so the field does work.
- from B to D
~ B and D are on different circles, so there is a voltage between them.
- in none, because a force acts on the charge all the time
~ A force does act, but the work is zero when the start and the end are on the same equipotential surface.
> A and B are on the same equipotential surface, so $U = 0$ and $A_e = eU = 0$, regardless of the path.

? The charges $+2\,\mathrm{nAs}$ and $-2\,\mathrm{nAs}$ are $4\,\mathrm{cm}$ apart. What is the field strength at the midpoint between them? Enter it in $\mathrm{kN/As}$.
= 90 kN/As | 1
~ 0 | You subtracted the fields. At the midpoint both point towards the negative charge, so they add up.
~ 45 | This is the field of one charge; add the other one, which points in the same direction.
~ 22.5 | You took the distance $4\,\mathrm{cm}$, but to the midpoint it is only $2\,\mathrm{cm}$.
~ 90000 | This is the field strength in $\mathrm{N/As}$; convert it to $\mathrm{kN/As}$.
> Each charge gives $9.0 \cdot 10^9 \cdot 2 \cdot 10^{-9}/0.02^2\,\mathrm{N/As} = 45\,\mathrm{kN/As}$, both fields in the same direction: $90\,\mathrm{kN/As}$ in total.

? A large flat plate with an area of $0.50\,\mathrm{m^2}$ has an evenly distributed charge of $1.77 \cdot 10^{-8}\,\mathrm{As}$. What is the field strength near its middle? Enter it in $\mathrm{V/m}$.
= 2000 V/m | 20
~ 4000 | This is $e/(\varepsilon_0 S)$, the field of a capacitor. A single plate sends field lines to both sides, so the field is half as large.
> $E = \frac{1.77 \cdot 10^{-8}}{2 \cdot 8.85 \cdot 10^{-12} \cdot 0.50}\,\mathrm{V/m} = 2000\,\mathrm{V/m}$.

:::simboli
E | electric field strength | E = \frac{F}{e} | N/As | the same as V/m
\vec{E} | field strength vector | | N/As | the sum of the contributions of all the charges
\vec{E}_1, \vec{E}_2 | contributions of the individual charges | | N/As
E_1, E_2, E_i | field strength of an individual charge or plate | | N/As
E_x, E_y | components of the field strength | | N/As
E_{1x}, E_{2x} | $x$ components of the contributions | | N/As | with a sign
e | charge | | As | on a plate or a layer of sheeting
e_1, e_2, e_i | charges that create the field | | As
r, r_i | distance from the charge to the point | | m
\varepsilon_0 | permittivity of free space (electric constant) | | As/(V\,m) | $8.85 \cdot 10^{-12}$
S | area of the plate | | m^2
h | distance of point P from the midpoint of the line segment AB | | m
A, B | positions of the charges | | | $\overline{AB}$ is the distance between them
U | voltage | U = E d | V
d | separation of the plates | | m
:::

<<RACUN
vrednost: 9*10^9*4*10^-9/0.03^2 | 40000
vrednost: 9*10^9*8*10^-9/0.15^2 | 3200
vrednost: 9*10^9*2*10^-9/0.05^2 | 7200
vrednost: 3200-7200 | -4000
vrednost: sqrt(3^2+4^2) | 5
vrednost: 36/0.0025 | 14400
vrednost: 14400*0.6 | 8640
vrednost: 14400*0.8 | 11520
vrednost: 2*8640 | 17280
vrednost: 2*11520 | 23040
vrednost: 500000/(2*8.85*3) | 9416.2
vrednost: 500000/(8.85*3) | 18832.4
vrednost: 18832*0.04 | 753.3
vrednost: 9*10^9*2*10^-9/0.02^2 | 45000
vrednost: 2*9*10^9*2*10^-9/0.02^2 | 90000
vrednost: 2*9*10^9*2*10^-9/0.04^2 | 22500
vrednost: 1.77*10^-8/(2*8.85*10^-12*0.5) | 2000
vrednost: 1.77*10^-8/(8.85*10^-12*0.5) | 4000
>>
