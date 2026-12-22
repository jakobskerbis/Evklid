# Evklid Folio – isolated experiment

Branch: `chatgpt/folio-test`, starting from main at `a553e3b124b67f8c0e92ab21aed1b3f22bb7de1b`. This is a prototype integrated into the real application, not a second application and not a production release.

- The existing device style id `cist` is retained to avoid migrating settings. In this branch its display name is Folio and its default light and dark palettes are replaced. Other style choices, custom colors and language settings remain available.
- All existing web entry points, views and dynamic modules use the shared presentation layer. The navigation is the real existing navigation; on a wide desktop with a mouse it becomes a reading-room rail. On narrower, touch, docked, keyboard and authentication layouts the established navigation remains.
- Atlas: handwritten lesson sheets, textbook, practice, lab, exam papers and cards. Ritem: real learning path, daily training and progress, without invented data. Studio: existing tutor, scientific and graphing calculator, tools, notes, scanner, windows. Their existing interaction code and data-driven colors are not rewritten.
- 3D atlas and microscope use dark Folio chrome. The Folio pen pass shades solid surfaces. Geometry, camera controls, model time steps and measurements retain their original logic.
- Native shell shares the palette and smaller radius values; WebViews use this branch only if they point at an isolated test server. No Android/iOS release has been built or published.
- Standalone public, account, payment and teacher pages share the colors and typography. No change to payment, permissions, server logic, AI calls, content or database migrations.

## Run locally

```sh
git clone --branch chatgpt/folio-test --single-branch https://github.com/jakobskerbis/Evklid.git evklid-folio
cd evklid-folio
npm ci
npm run dev
```

Use a fresh checkout with its own local database and no production environment or credentials. `npm run dev` sets `EVKLID_MOCK=1`. For native testing, use a test build with `EXPO_PUBLIC_API_URL` pointing to the separate test server, not evklid.app.

## Verification before review

- Run `node --test test/vmesnik/folio.test.js`, `npm test`, and `node scripts/preveri-aplikacijo.cjs`. Native: typecheck and lint according to mobile/AGENTS.md.
- Capture desktop 1440+ px (rail), 1280 px, 390/360 px phones, landscape tablet, light/dark, RTL, enlarged text, forced colors, reduced motion and keyboard/docked windows.
- Exercise all available routes with a mock account: sign-in/onboarding/account, path/topic/practice, textbook/lab/3D, tutor, calculator modes, scanner, notebook, exams/competitions, schedule, games/collections, feedback and profile/settings. Verify hidden and access-gated functions stay gated. Check real-device accessibility and screen reader behavior.
- Check browser console/network, contrast, overflow, focus, touch targets, service worker/offline startup, actual simulation and graph behavior. This branch is not ready to merge solely because static checks pass.

No merge or production deployment is part of this experiment.


## Folio 2: anti-generic design review (2026-12-14)

The test-site screenshot showed a largely unchanged original layout. Folio is now the final first-paint stylesheet; its study index and desktop rail are deliberately different from a generic card dashboard.

Evidence reviewed:
- Nielsen Norman Group, [Problems with Generic Prompts in Design Work](https://www.nngroup.com/articles/vague-prototyping/): clutter, repetition, low information density and illogical content flow.
- CHI EA 2026, [Looks Good, But Is It Usable?](https://doi.org/10.1145/3772363.3799002): guidance, error recovery, prevention and efficiency are weaker than surface convention.
- [How to recognise a UI made by AI and how to avoid it](https://stacks.jakubdudek.com/anti-slop-ui): practitioner commentary (not peer-reviewed), including the second-wave cream/serif/green visual cliché.

Design acceptance criteria:
1. Learning path uses real chapter sequence, completion percentage and next lesson; no invented metrics or duplicate action handlers. A compact index replaces stacked cards and pulsing nodes. Existing access restrictions and navigation semantics remain.
2. Use functional grouping, not a card around every item. Existing controls must remain reachable by touch, keyboard and screen reader. Do not remove a working feature to achieve visual simplicity.
3. Illustrations belong to actual lessons and experiments; scientific colors, equations, geometry, controls and animation are not restyled for decoration. The calculator, scanner and notebook are work surfaces, not promotional landing pages.
4. Type and color express meaning; don't substitute a fashionable editorial palette for deliberate hierarchy. Preserve the Evklid logo and familiar terminology. Avoid fake status badges, arbitrary icons, sales copy and gratuitous effects.
5. Check every future feature for waiting, empty, offline, error, retry, focus, overflow, language and access-gated states. The mock AI banner must remain truthful. Do not claim functional coverage without testing.

Desktop rail begins at 1280 CSS px with sufficient height, mouse and no docked window. Compact pilot pre-test spacing is adjusted for 360 px screens without reducing its instruction text or button target. Browser, device and RTL checks are still required; this revision is not approved for production.


## Folio 3 — Inkwell (2026-12-14)

User-directed visual language: hand-inked 1930s cartoon and printed animation title cards, as seen in the historical references behind Cuphead. All five SVGs are original drawings made for Evklid, with no reused characters or game assets. The drafting-compass figure represents the learning index; the four drawn signs label existing learning actions. Aggregate completion is calculated from the actual path and renders identically on the server and client. Ink frames and uneven outlines are reserved for key controls and the title, not every content container. Scientific illustrations, geometry, formula rendering, actual graphs, and simulation logic are unchanged.

References:
- Studio MDHR's [developer interview](https://www.gamedeveloper.com/business/road-to-the-igf-studio-mdhr-s-i-cuphead-i-) on traditional inked drawings and 1930s rubber-hose animation.
- [Viewer comments under the r/webdesign redesign video](https://www.reddit.com/r/webdesign/comments/1tzf8j3/ai_will_replace_designers/): a generic restyle still lacks personality; fix layout, spacing and typography, not only colors.
- [r/webdesign discussion](https://www.reddit.com/r/webdesign/comments/1umxxfg/when_a_website_looks_ai_what_does_that_actually/): redundant status, fake buttons, template composition, poor readability.

Folio 2 desktop rail was removed after regressions in window dragging and admin table responsiveness (run 49322934033). Restore native horizontal navigation instead of changing body width. The original infinite GPU pulse remains tested in Igriv; Folio gets its own test of the deliberate static, visible marker and real progress. The previous narrow-phone pretest spacing fix is retained. The test suite and browser screenshots are required before merge. Native is a coordinated palette only; full native illustration work and every individual view still require a device review.

No changes to production, access controls, or server data. This remains an experiment.


## Folio 4 — mathematical typewriter and illustrated geometry (2026-12-14)

Branch owner scope: `chatgpt/folio-test`, draft PR #1495, isolated Render preview. The preceding baseline `33cc1058` passed Testi and CodeQL. Main is not a target for this work.

- Calculator → Tools → Mathematics → Geometry → Geometrijska telesa: a lazy mount of the **existing** `public/3d/modeli/matematika/telesa.js` and its standard viewer. Default example is the square pyramid. The original controls, construction, sections, nets, labels and formulas are reused. No parallel geometry or mathematical engine. GPU resources are disposed when the calculator tool is hidden or detached; control values are retained in the current calculator session. Full-screen link uses the same model and selected parameters.
- Ink is explicit via the model parameter `folio=1`; only geometry receives the paper stage, matte pigments, dark edges, preserved dashed hidden edges and shader hatching. Biology, chemistry and the ordinary geometry display retain their original presentation. Hatching changes color only, not vertex positions, picking or section math.
- The existing scientific calculator gets a metal-and-ivory typewriter treatment and a paper calculation history; 2D plotting uses paper/ink colors. No new or fake keyboard controls, sound, physical 3D mechanism or claim of RTX output. Standalone calculator also loads Folio last. Existing dark mode and forced-color fallback remain.
- The label uses the model's Slovenian name; other UI languages reuse their translated Geometry topic plus 3D. Existing model-specific Slovenian control labels have not been independently translated.

### Coordination and acceptance gates

| Work | Scope | State |
|---|---|---|
| Calculator / geometry presentation | Folio branch only | Implemented; CI and visual validation required |
| Other active calculator work | #1491 (discontinuous graph), #1481 (notebook 3D graph), #1483 (responsive windows) | Keep separate; compare changes before a future integration |
| RTX | Existing `scripts/atlas/rtx/`, `scripts/lab-foto/`; #994 awaits chemistry renders | Do not overwrite `naloga.txt`, swap manifests, stop a process, or use GPU without checking local `stanje.json` and agreeing on a free slot |
| Asset prototype | Standalone RTX typewriter and textbook-plate preview planned; no production assets | RTX run and image review remain blocked without device access |
| Release | PR #1495 and free test Render | Do not merge; verify exact SHA and actual preview |

Required checks: select/change dimensions of a pyramid, cone, cylinder and Platonic solid; verify volume and surface outputs against existing tests; rotate, unfold, section, reset, change tools, return, and confirm state and WebGL resources; check mobile, zoom, keyboard, dark and high-contrast modes, and offline/error states. Compare actual screenshots to a hand-illustrated textbook, not just CSS declarations. Review the GPU job with its owner before any local execution. No coordinator access to another person's private workspace or local computer is assumed.

Direct calculator preview: `/kalkulator?mode=tools&tool=telesa`. Direct 3D geometry preview: `/3d#telesa?telo=piramida4&folio=1`.

### Graphite refinement (2026-12-15)
Folio solids use three density-dependent, antialiased pencil hatch layers, subtle grain, matte desaturated pigments and layered contact shadows. The actual lit surface controls hatch density. Transparent mode and ordinary model rendering remain unchanged. No RTX render or visual validation claimed. The previous CI failure was a stale exact revision assertion (3 instead of 4), corrected without removing the functional assertions.

## Folio 5 — illustrated interface (2026-12-15)

The shared screen stylesheet draws the navigation, menus, fields, buttons,
dialogs, windows, messages, study and practice views, tools, notebook controls,
scanner frame, 3D and microscope controls, account, teacher and public pages.
The Alpine illustration is original. A 6 × 4 SVG sheet supplies the 24 small
drawings. The existing icon is replaced visually only after the sheet loads.
Keep the loader in sync with scripts/slike/build-icons.js when regenerating icons.
The existing Evklid soft keyboard and scientific calculator use the same
typewriter keys. The system keyboard, formulas, plots, camera and notebook
content remain under their existing renderers.

Native tabs use five 25 and 75 pixel PNG exports from the same sheet (map,
book, tutor, camera, profile). Shared native controls use the paper and ink
theme. Native builds still need device review.

Run node --test test/vmesnik/folio*.test.js with the CI Playwright installation
for the phone keyboard, theme switch, high contrast, missing sheet and desktop
calculation. Check the preview on an actual phone and iPad before any merge.
No production deployment or release of the native app is part of this test.

The separate test password form, error pages and report unsubscribe screen
share a self-contained illustrated sheet. Images are embedded at startup.
The list of public URLs and the password handling are unchanged.

## Folio 6 · Lesson sheets and moving illustrations

Caveat is served locally in two subsets for Slovenian headings and paragraphs.
KaTeX, source code and instrument scales keep their own lettering. Four original
SVG studies use 48 drawings each and play once over four seconds. The reduced
motion setting leaves the first drawing in place. Lite mode omits the studies.

Experiment diagrams use ink contours, hatching and wood grain. Wheel angles
come from the cart and string displacement. The existing model clock controls
the physics. The three experiments with a photo option start in drawing mode
on Folio and continue to honor an explicit selection. The viewer applies pen
shading to ordinary solid materials. It preserves special shaders, textured
surfaces, transparent parts, data colors and the dedicated organ display.
