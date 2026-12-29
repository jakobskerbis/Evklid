# Evklid – notes for Claude

Details live in the linked docs; this file holds only what every session must know.

## Before work
- Read `docs/koordinacija.md` (threads, rules, cards for j) and `docs/koordinacija-stanje.md` on branch `review/chatgpt-audit` (live state, takeovers). #539 is only a log.
- Follow `docs/token-rules.md`: quality first, then tokens. At most 2 subagents per thread at a time.
- Never read `server/vsebina/university-extra.js` or `docs/predmetniki-*.md` whole; use `node scripts/vsebina/lesson-topic.js <id>` and `grep -n`.

## File ownership
Exact files and owners: table in `docs/koordinacija.md` §3. Never change another active thread's files without agreeing first; file a finding instead.
- **Calculator and answer checking** (`public/graph/*`, `server/practice/check.js` …): only the thread »Prevzemi kalkulator«. Findings go to `docs/revizija/register.md` on `review/chatgpt-audit` (next free AUDIT ID).
- **UI/UX** (layout, CSS, navigation, accessibility): only its owner thread (`docs/koordinacija.md` §2). Findings go to `docs/NACRT-UX-UI.md` §3 (UX-1xx).

## Review and approval
- Every merge to `main` needs j's decision card; the only exception is a pure speed or efficiency change (below).
- Three reviews before merge, `docs/pregled.md`; small fixes need pass 1 plus one reviewer (§1 says what counts as small).
- j decides on functionality, maths verdicts, tutor system prompt, UX, prices, payments, accounts, personal data, security and every calculator merge. When unsure, ask.
- Other speed or efficiency changes with unchanged behaviour need no j approval, but do need independent reviews, green CI, a before/after measurement and no loss of test coverage.
- CI state: `node scripts/ci-stanje.mjs <PR|SHA>`.

## Code
- Tests go in `test/<area>/`, never directly in `test/` (`test/zvezek-*.test.js` stay for now); helpers in `test/pomocniki/`, data in `test/fixtures/`.
- Move files only with `node scripts/premakni.mjs <from> <to>`; check wildcard paths by hand.
- New code files have at most 1,500 lines; files in `test/skripte/velikost-meje.json` may not grow.
- The app name comes from `brand.json`; old names only in compat code that reads `legacy`. Rename only with `node scripts/preimenuj.js <Ime>` (read its header). »Evklid« is also a maths word: never mass-replace it.

## Content
- Lessons: format in `content/lessons/README.md`, prompts from `node scripts/vsebina/lesson-brief.js [--review|--read] <ids>`, check with `node scripts/vsebina/check-lesson.js -q <files>`. Written and reviewed by Opus (or Fable), never Sonnet.
- New or changed UI strings only for `LIVE_UI_LANGUAGES` (sl, en, de, hr, it, hu); other `public/i18n/ui/*.json` are frozen until j unfreezes them.

## Wiki
- A lasting decision by j: add a row on top of `docs/wiki/Odlocitve.md` in your PR; a standing instruction also goes in `docs/wiki/Navodila.md`.
- After adding docs, tests or `EVKLID_*` flags run `node scripts/wiki.mjs`. The repo is public: write nothing private.
