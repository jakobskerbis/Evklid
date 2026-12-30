# Briefs for university lessons (coordinator B)

English on purpose (read by agents). Shared rules, then one section per role. The worktree and lesson ids are in the prompt.

## All roles
- The worktree is shared: touch only your lessons and their sketch packages; re-read a file before every edit. No commit, push or sub-agents.
- Quality at least that of the existing lessons (compare with `UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo`, `UNI-ULFKKT-FIZ/prvi-zakon-termodinamike`): worked examples, 3 exam tasks, 5 questions, 3 »premisli«, figures, mind map, sketch. Examples come from the professions of the programmes that have the topic (`node scripts/vsebina/fakultetne-lekcije.js --json`, `programIds`).
- True statements only: state the conditions; no »vedno«, »samo«, »mora«, »večina« unless strictly true. Recheck every assumption, not only the arithmetic.
- Constants and material data from a real source (`https://physics.nist.gov` and `https://webbook.nist.gov` open with curl; a venv with iapws, CoolProp, cantera, chemicals; otherwise WebSearch), never from memory; mind the physical state and the temperature.
- In `:::simboli` never write `|` inside a formula (use \lvert \rvert). Decimal numbers in a list are separated by semicolons, also in mind maps.
- Checks: `node scripts/vsebina/check-lesson.js -q <files>`, `node scripts/vsebina/check-gradivo.js -q <mind maps>`, `node --test test/skripte/mat-zapis.test.js test/vsebina/skice.test.js`. Layout: ALWAYS `node scripts/vsebina/preveri-videz-lekcij.cjs --samo <id> [...]`; without `--samo` it runs all lessons.
- Put `flock /tmp/evklid-brskalnik.lock` before every browser or layout command.

## Write
Run `node scripts/vsebina/lesson-brief.js <ids>` and follow it. Phone first: long calculations on their own line, tables of at most 3 narrow columns. A »premisli« question must make sense when read alone (oral practice uses it). Reply: at most 3 lines per lesson plus the best sketch idea.

## Truth check
You did not write the lesson. Recompute every worked example, exam task, quiz key and distractor independently; test every general claim for a counterexample or a missing condition; verify each constant against a source. Fix faults as you find them. Reply: faults found and fixed, constants without a source.

## Sketch
One package per lesson in `public/skice-lekcij/<name>/` (pattern: `public/skice-lekcij/drsece-okno/`). The student changes something and sees the idea of the lesson; the text asks for a prediction first and says what to try and notice. Numbers agree with the lesson.
- Touch: `touchstart` handler with preventDefault (non-passive), otherwise the page scroll cuts off the drag. Do not redraw the handle on `pointerdown` or during a drag.
- Nothing gives the answer away: numbers, »Opazi« and pictures appear only after the prediction, in step with the animation. Animations can be paused and respect prefers-reduced-motion.
- After »Start« the moving picture must be on screen at 360 px: put the controls for running directly under the picture and scroll to it when a run starts (pattern: `public/skice-lekcij/vogali-in-val/`).
- Check with real touch at 360 px and mouse at 1280 px, light and dark, keyboard, targets of at least 40 px, no covered labels. Regenerate `tisk.html` with `scripts/**/skice-tisk.cjs`.

## References (j, 2026-12-29: »Naj ima vsaka tema tudi referencni material v učbeniku«)
Every topic gets 2 to 5 freely and legally available sources for exactly this topic in `content/references/teme-<subject>.json` (`topicItems`, format and rules in `content/references/README.md`; shown at the end of the lesson). Link straight to the chapter, lecture or notes, not to the book's front page. Slovenian sources first where they exist, at least one with exercises if possible. Open every page (curl): copy title, author and licence from the page, never from memory; HTTP 200. The source must match the lesson's content, notation differences are fine. Check: `node --test test/vsebina/references.test.js`.

## Review
Run `node scripts/vsebina/lesson-brief.js --review <ids>`. Check method, level, missing definitions, notation, sketch against text. After the truth check only spot-check numbers. Say whether each lesson is at least as good as the existing ones.

## Student reading
Run `node scripts/vsebina/lesson-brief.js --read <ids>` and follow it exactly. Try the sketch as a student at 360 px. Never change numbers or quiz keys: report them as `DVOM:`. Reply: at most 4 lines per lesson.

## Lean
One file per lesson in `lean/Evklid/Lekcije/`, pattern: the finished files in `UNI_ULFKKT_STATVAR` and `UNI_ULFKKT_NUMVAR`. Prove the lesson's theorems, examples, exam tasks and numeric quiz answers; every theorem has a `trditev:` docstring that says exactly what is proved. No `sorry`, no new axioms (`#print axioms`), no warnings. Take the lesson sha256 for the header last. Name what is not in Lean.

## Lean fidelity review and attack
Fidelity: does each Lean statement say what the lesson says (hypotheses, units, rounding)? Attack: try to show that a statement is vacuous, trivially true through its definitions, or weaker than its docstring. Fix the Lean file; never edit the lesson, report it.

## Division of close topics
- `UNI-ULBF-FMETRAZ/korelacija-in-regresija` (written): scatter plot, r and Spearman, fitted line by completing the square, SE of the slope, intervals, residuals, traps in field data.
- `UNI-ULBF-CSTAT/linearna-regresija` (to write): normal equations by partial derivatives, SST = SSR + SSE, ANOVA table and F-test, intercept, multiple regression.
- `UNI-UMFKBV-BIOMET/regresija-in-korelacija` (to write): experiments with a chosen x (fertiliser dose), quadratic response and optimum dose, replicates and lack of fit, calibration, comparing slopes.

## Queue 1: all of physics at UL FMF (j, 2026-12-29: »najprej do konca pokrij fiziko na UL FMF«)
88 topics (`node scripts/vsebina/fakultetne-lekcije.js --program UL-FMF-FIZ`), pairs in study order. Course prefix `UNI-ULFMF-` unless given.
1. MEHANIKA1: centralne-sile-in-keplerjev-problem + lagrangeov-formalizem
2. KLASMEH/hamiltonov-formalizem + UNI-ULFS-PDEKOMPL/parcialne-diferencialne-enacbe
3. EMPOLJE: magnetostatika + maxwellove-enacbe
4. UNI-ULFKKT-KVANT: uvod-v-kvantno-mehaniko + harmonski-oscilator
5. UNI-ULFKKT-KVANT: vrtilna-kolicina-in-vodikov-atom + spin
6. MODERNA1: vodikov-atom-in-kvantna-stevila + spin-in-vecelektronski-atomi
7. UNI-ULFKKT-KVANT/perturbacijska-teorija + MODERNA2/molekule-in-trdna-snov
8. STATTERMO: boltzmannova-porazdelitev + particijska-funkcija
9. STATTERMO/kvantni-plini + FTS/kristalne-strukture
10. FTS: rentgenska-difrakcija + fononi-in-toplotna-kapaciteta
11. FTS/pasovna-struktura + WELEKTR1/diode
12. WELEKTR1: linearna-vezja + izmenicni-tok
13. WELEKTR1: tranzistorji + idealni-operacijski-ojacevalnik
14. WELEKTR1/uporaba-operacijskih-ojacevalnikov + NFIZMER/operacijski-ojacevalnik
15. NFIZMER: fourierova-analiza-signalov + sum-in-razmerje-signal-sum
16. NFIZMER/detektorji-svetlobe + UNI-ULFS-NMEHATR/delovanje-laserja
17. NJEDRA: modeli-jedra + razpadi-alfa-beta-in-gama
18. NJEDRA: jedrske-reakcije + interakcija-sevanja-s-snovjo
19. NJEDRA: sibka-interakcija + kvarki-in-hadroni
20. MODERNA2/osnovni-delci + NFIZPRAK4/detektorji-sevanja
21. NMEHKONT: tenzor-napetosti + tenzor-deformacij
22. NMEHKONT: hookov-zakon-za-izotropno-snov + elasticni-valovi
23. NMEHKONT: navier-stokesova-enacba + vrtincnost-in-potencialni-tok
24. NASTRO1: nebesne-koordinate + keplerjevi-zakoni
25. NASTRO1: teleskopi + sevanje-zvezd
26. NASTRO1: hertzsprung-russellov-diagram + galaksije
27. NASTRO1/kozmologija + NOSNMET/sestava-in-plasti-atmosfere
28. WFIZATM: sile-v-atmosferi + suhoadiabatni-in-vlaznoadiabatni-gradient
29. WFIZATM: vlaga-in-oblaki + sevanje-v-atmosferi
30. NOSNMET/splosna-cirkulacija + UNI-ULFS-NMERITVE/merjenje-temperature
31. UNI-ULFS-NMERITVE: merilni-sistem + zajem-in-vzorcenje-signalov
32. NFIZPRAK1/zapis-meritev-in-porocilo + UNI-ULFKKT-NPRFIZ/statisticna-obdelava-rezultatov
33. UNI-ULFKKT-NPRFIZ/napake-in-prilagajanje + UNI-ULFKKT-NOSNPROG/graficni-prikaz-in-obdelava-podatkov
34. NRACPRAK/latex + NRACPRAKF/numericno-racunanje-z-numpy
35. NFIZPRAK2/specificna-toplota-in-kalorimetrija + NFIZPRAK3/osciloskop-in-merilni-instrumenti
36. NFIZPRAK3/nihajni-krog + NFIZPRAK5/interferometrija
37. NFIZPRAK4: franck-hertzov-poskus + hallov-pojav
38. NFIZPRAK5: molekulska-spektroskopija + spektroskopija-zarkov-gama
39. NFIZPRAK5: jedrska-magnetna-resonanca + superprevodnost
40. MAT4/posebne-funkcije + MATFIZ/posebne-funkcije

Close to existing lessons of other courses (check first whether the existing lesson can serve the topic; write only what is missing): MATFIZ/{gradient-divergenca-in-rotor, krivuljni-in-ploskovni-integrali, parcialne-diferencialne-enacbe, potencne-in-fourierove-vrste}, NRACPRAKF/{napake-in-prilagajanje, numericno-resevanje-diferencialnih-enacb}, VERJFIZ/{klasicna-verjetnost, slucajne-spremenljivke-in-porazdelitve}.

## Queue 2, after physics (j, 2026-12-29: »nadaljuj z naslednjimi temami po seznamu«)
Pairs in writing order; new topics come before more Lean proofs. After these pairs continue with `node scripts/vsebina/fakultetne-lekcije.js --json` (`programs` ≥ 5, most programmes first).
1. WRASTBIOK/rastlinski-hormoni + AFIZROST/fotosinteza
2. NIMUNO/prirojena-imunost + NFIZIOL/endokrini-sistem
3. NOSNPROG/seznami-in-nizi + NPROG1/funkcijsko-programiranje
4. ELSTROJ/trifazni-transformator + ELSTROJ/asinhronski-stroj
5. ELSTROJ/sinhronski-stroj + OSNINZ/enote-in-dimenzijska-analiza
6. FIZKEM/arrheniusova-enacba + KVANT/uvod-v-kvantno-mehaniko
7. NMOVZ/nukleinske-kisline + AGEN/populacijska-genetika
8. STROJGRAD/gredi-in-lezaji + STROJGRAD/zobniki
9. STROJGRAD/vijacne-zveze + NTEHRIS/tolerance-in-ujemi
10. ANALIZA2A/izrek-o-implicitni-funkciji + ANALIZA2A/metricni-in-topoloski-prostori
11. XAN3/integrali-s-parametrom + UMAT/metoda-najmanjsih-kvadratov
12. BIOMET/regresija-in-korelacija + CSTAT/linearna-regresija
13. OPB/relacijski-model + ASTAT/neparametricni-testi

## Left for later lessons (physics)
- MATFIZ/parcialne-diferencialne-enacbe: Green's functions, Poisson and other inhomogeneous equations, cylindrical and spherical coordinates (Bessel, Legendre), Sturm-Liouville, Robin eigenvalues, waves in 2D and 3D.
- After hamiltonov-formalizem: Hamilton-Jacobi, action-angle variables, perturbations; the variational principle (WMEH2/hamiltonov-princip).
- After maxwellove-enacbe: radiation (retarded potentials, dipole, antennas), relativistic form of the field, waveguides, dispersion, momentum and stress tensor of the field, higher multipoles.
- After the KVANT introduction: potential step, finite well, probability current, derivation of barrier transmission, coherent states; rotation and rotation-vibration spectra of molecules.
- MODERNA1/vodikov-atom-in-kvantna-stevila (formalism is in KVANT): orbital shapes, spectral series and level diagram, history of the Bohr model, descriptive use of quantum numbers.
- MODERNA1/spin-in-vecelektronski-atomi: screening, configurations, periodic system, Hund's rules, terms, spin-orbit coupling, Zeeman effect.
- NFIZPRAK5/jedrska-magnetna-resonanca: T₁, T₂, echo, chemical shift. KVANT/perturbacijska-teorija: fine and hyperfine structure, exchange energy.
- After MODERNA1: bonding and crystal field (MODERNA2/molekule-in-trdna-snov), line intensities and polarisation, Auger effect, helium singlet and triplet, Paschen-Back (perturbacijska-teorija).
