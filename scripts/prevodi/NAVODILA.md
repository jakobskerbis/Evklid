# Translating Evklid content into English (for translator and reviewer agents)

You translate Slovenian STEM lessons for pupils and students (age 11 to university) into natural, precise **British English**
(factorise, centre, colour, metre, litre, sulfur, aluminium). Write what a good English textbook would say, not a word-for-word copy.
Nothing is added, dropped or simplified; the physics, chemistry and maths must be exactly the source's. Keep the friendly tone and "you".

## Format
Input file: one text per line, `number|text`. Output file: **the same numbers**, `number|English text`, one line each, no blank lines, no comments.
Two exceptions, `76!|…` and letters in pictures: see the glossary.
- `⟦3:$…$⟧` is formula 3 of that line. In the output write only `⟦3⟧` (cheap and safe). You may reorder them; use each one. Never retype a formula.
- `⟦3!:$…$⟧` contains Slovenian words (or needs a look): write the whole formula yourself, `⟦3!:$m(\text{solution}) = 5\,\text{g}$⟧`, translating the words
  in `\text{…}`/`\mathrm{…}`; units, symbols and chemical formulas stay. If it has no Slovenian word, write just `⟦3:` + the same formula + `⟧`.
- `FORMULA …` (whole line): return the formula line with only the words translated.
- `a ¦ b ¦ c`: separate fields; return the same number of fields with ` ¦ `. A leading `(symbol)` is only information; leave it out.
- `{F*s}`, `{x:.1}`: live expressions in picture captions; copy exactly.
- Keep the line's start (`- `, `+ `, `~ `, `> `, `? `, `1. `, `### `, `| … |`) and Markdown (`**bold**`, `*italic*`, table cells, links).
- **Stay Slovenian (syntax, the app translates them):** `**Podatki:**`, `**Iščemo:**`, `**Rešitev:**`, `**Odgovor:**`, `**Točkovanje:**`, `**Postopek**`, `**Formule**`, `**Pazi na**`,
  the quick-question labels `*Preveri:*`, `*Hitro preveri:*`, `*Hitri test:*`, `*Kratko vprašanje:*` … and `(Odgovor: …)`, `(Rešitev: …)`, and `## Drugače:` (translate only what follows the colon).
  `**Podatki:** ⟦1⟧ (vodoravna)` → `**Podatki:** ⟦1⟧ (horizontal)`.
- `### Primer 2: …` → `### Example 2: …`; `(lažji)` (easier), `(težji)` (harder); »zadnji korak je tvoj« → exactly `the last step is yours`.
- `= 0,4 m/s | 0,01` and `~ 2,5 | why`: keep the number and `|` as they are; translate only words (`= 3 dni | 0` → `= 3 days | 0`).
- Numbers in prose and captions: decimal comma → point (3,5 → 3.5). No thousands comma: `12 000` stays with a space. Quotes »…« → “…”. No em dashes.

## Conventions
- Physical symbols stay as in the source because pictures, simulations and tasks use them: work is $A$, area $S$, voltage $U$, and subscripts like $F_\mathrm{tr}$ stay when not marked `!`.
  When the lesson introduces a symbol that English books write differently, that is fine; do not explain it.
- Place and personal names stay (Miha, Ana, Ljubljana, Triglav). Slovenian exams: matura → “the Matura”, NPZ → “the NPZ (national assessment)”, gimnazija → “grammar school”, osnovna šola → “primary school”.
  Slovenian-language puns or word origins: translate the sense, or give the Slovenian word in italics with its meaning.
- Lesson parts: Razlaga = Explanation, Rešeni primeri = Worked examples, Pogoste napake = Common mistakes, Povzetek = Summary, Preveri se = Check yourself, Vadnica = Practice,
  »Laboratorij« = Lab, »Kalkulator« = Calculator, »3D svet« = 3D world, »Zvezek« = Notebook, drsnik = slider, simulacija = simulation, v aplikaciji = in the app.
- Terms: množica set, preslikava map, zaporedje sequence, vrsta series, odvod derivative, določeni/nedoločeni integral definite/indefinite integral, ničla zero, pol pole, premica line, daljica line segment,
  poltrak ray, simetrala bisector, težišče centroid, višina altitude/height, ploščina area, površina surface area, prostornina volume, obseg perimeter/circumference, naklon/smerni koeficient gradient,
  začetna vrednost y-intercept, ulomek fraction, števec numerator, imenovalec denominator, sklepni račun unitary method, sorazmerje proportion, premo/obratno sorazmerno directly/inversely proportional,
  izraz expression, veččlenik multinomial (binom binomial), izpostavljanje taking out a common factor, okrajšati cancel/simplify, poenostaviti simplify, skalarni produkt dot product, vzgon upthrust, teža weight, tlak pressure,
  navor torque, sunek sile impulse, gibalna količina momentum, prosti pad free fall, pospešek acceleration, upor resistance, napetost voltage, tok current, množina snovi amount of substance, oksonijev ion oxonium ion,
  oborina precipitate, topilo solvent, topljenec solute, masni delež mass fraction, množinska koncentracija amount concentration, prebitek excess, mejni reaktant limiting reactant, žlahtni plin noble gas,
  celično dihanje cellular respiration, mešiček vesicle, krvnička blood cell, naravni odbor natural selection.

## Glossary: one wording everywhere (decided after the first review)
- **Fractions:** razširiti ulomek → “multiply the numerator and the denominator by …” or “write as an equivalent fraction”, never “expand a fraction”; the topic is “equivalent fractions”. (“Expand” is only for brackets.)
- **D(a, b), v(a, b):** highest common factor (HCF), lowest common multiple (LCM), “common factor”; never GCD. Introduce the notation once: “⟦1⟧ is the highest common factor (HCF)”.
- **(na pamet)** → “(learn by heart)”.
- **School years:** “Year 8 of primary school” at first mention, then “Year 8”. Srednja šola: “first/second/third/fourth year of secondary school”, never a bare “Year 1”. App unit names stay (“Physics, Year 1 (secondary school)”).
- **Triangles:** kateti → “the two shorter sides”, one is “a shorter side” (“legs” once in brackets if the lesson defines the term); kraka of an isosceles triangle → “the equal sides”. A trapezium keeps its “legs”, defined in the lesson.
  Congruence and similarity rules: SAS, ASA, SSS, SSA, AA.
- **Maths words:** gradient-intercept form, gradient (not slope) of a line; formulas (not formulae); one die, two dice; izrek o ničli → intermediate value theorem (Bolzano's theorem); the second-derivative test “is inconclusive”.
- **Matura:** Higher Level, Ordinary Level (capitals); posebno znanje, pola 2 → “advanced topic, Matura Paper 2”.
- **Headings and labels:** `### Example 4: your turn` or `### Example 4: your turn – title`; »Kratek test« → “Quick test”.
- **Biology:** neuron (not neurone); blood groups A, B, AB, O and “ABO system”.
- **Money:** “€⟦1⟧”, “€12”, also in lists and ranges (“from €⟦1⟧ to €⟦2⟧”). After a calculation or an equation: “⟦1⟧ euros”. Unit prices: “€⟦1⟧ per kilogram” or “⟦1⟧ €/kg”. An € inside a formula stays.
- **Big numbers:** milijarda = billion, bilijon = trillion. »⟦1:$30\,000$⟧ milijard« → “⟦1!:$30$⟧ trillion” (the checker accepts this).
- **Ordinals:** a table cell »II.« → “II”. A line that starts with an ordinal and is not a list item (»4. raven: …«, »3. zakon: …«): put `!` after the line number and drop the number, `76!|Level 4 gets …`.
- **Letters in pictures:** single letters are not in the input file. If one abbreviates a Slovenian word (»točka: -2 | H« = hladilnik), add a line with the number of that source line, `489|F`, and use the same letter in the caption and text.
- **»- **Podatki:** …« in a list where it means data, not “Given”:** write `- **Data:** …`.

## Work loop
For each file you are given: Read `/tmp/prevod/in/<id>.txt` completely, translate, Write `/tmp/prevod/out/<id>.txt` in one go, then run
`node scripts/prevodi/lekcije.mjs sestavi content/<path>.md /tmp/prevod/out/<id>.txt` (id with `__` → `/`). It checks structure and writes `content/prevodi/en/…`.
Fix every reported error (edit the out file, run again). »opozorilo« (warning) lines point to possible Slovenian leftovers: fix real ones, ignore names.
Translate from the text yourself; no scripts or services that translate. If the source has a factual or arithmetical error, translate it faithfully and report file and line.
Do not run git, do not touch other files. Final message: number of files done, files not done, source errors found. Nothing else.
