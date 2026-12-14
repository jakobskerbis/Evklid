# Evklid Folio – isolated experiment

Branch: `chatgpt/folio-test`, starting from main at `a553e3b124b67f8c0e92ab21aed1b3f22bb7de1b`. This is a prototype integrated into the real application, not a second application and not a production release.

- The existing device style id `cist` is retained to avoid migrating settings. In this branch its display name is Folio and its default light and dark palettes are replaced. Other style choices, custom colors and language settings remain available.
- All existing web entry points, views and dynamic modules use the shared presentation layer. The navigation is the real existing navigation; on a wide desktop with a mouse it becomes a reading-room rail. On narrower, touch, docked, keyboard and authentication layouts the established navigation remains.
- Atlas: serif reading hierarchy, textbook, practice, lab, exam papers and cards. Ritem: real learning path, daily training and progress, without invented data. Studio: existing tutor, scientific and graphing calculator, tools, notes, scanner, windows. Their existing interaction code and data-driven colors are not rewritten.
- 3D atlas and microscope use dark Folio chrome. Geometry, models, camera behavior, scientific animations, measurements and rendering stage are intentionally untouched.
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
