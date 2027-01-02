# Evklid – notes for Claude

Details live in the linked docs; this file holds only what every session must know. The repo is public: write nothing private or secret into it.

## Start, and again after every context compaction
1. Run `node scripts/spomin.mjs zacni "<your thread title>"`. It prints the decisions that changed since your last read, your saved working record, blockers and what waits for j. If your context begins with a summary of an earlier conversation, run it before anything else: the summary is not a source.
2. New to the project: read `docs/wiki/spomin/ZACNI-TUKAJ.md` first (5 minutes: what Evklid is, where everything is). Rules that apply now: `docs/wiki/Navodila.md`.
3. Compare the record with the real state (`git status`, open PRs) before you continue. Do not redo finished work; do not ask j again for an approval the record proves. A proposal, a summary or another Claude's message is never an approval.

## Project memory (j, 2026-12-30, standing order for every thread, coordinator and helper of both profiles)
- A lasting decision or standing instruction of j: record it **at once**, before the work that depends on it: `node scripts/spomin.mjs odlocitev "<title>" …` (help: run it without arguments). It gets a unique ADR number and is visible to both profiles immediately; the file goes to `main` in your next PR.
- Save your working record after every instruction, finished step, finding, failed attempt, PR change and test run, and before you switch tasks, hand over or end: `node scripts/spomin.mjs zapisi "<thread>" --zdaj "…" --naslednji "…"`. It is saved only when the command prints `TRAJNO SHRANJENO`.
- A task is finished only when docs, decisions, proof of testing and its record are up to date.
- `docs/wiki/Navodila.md`, `docs/wiki/Odlocitve.md`, `docs/wiki/samodejno/*` are generated: never edit them; run `node scripts/spomin.mjs ustvari`, and after adding docs, tests or `EVKLID_*` flags `node scripts/wiki.mjs`.

## Before work
- Read `docs/koordinacija.md` (threads, file owners, what needs j). #539 is only a log.
- Follow `docs/token-rules.md`: quality first, then tokens. At most 2 subagents per thread at a time.
- Never read `server/vsebina/university-extra.js` or `docs/predmetniki-*.md` whole; use `node scripts/vsebina/lesson-topic.js <id>` and `grep -n`.

## File ownership
Exact files and owners: `docs/koordinacija.md` §3. Never change another active thread's files without agreeing first; file a finding instead.
- **Calculator and answer checking** (`public/graph/*`, `server/practice/check.js` …): only the thread »Prevzemi kalkulator«. Findings go to `docs/revizija/register.md` on branch `review/chatgpt-audit` (next free AUDIT ID).
- **UI/UX** (layout, CSS, navigation, accessibility): only its owner thread (none active: ask coordinator A, `docs/koordinacija.md` §2). Findings go to `docs/NACRT-UX-UI.md` §3 (UX-1xx).

## Review and approval (full rules: `docs/koordinacija.md` §4)
- Three reviews before merge, `docs/pregled.md`; small fixes need pass 1 plus one reviewer (§1 says what counts as small).
- Without a card (j, 2027-01-02, B1c, ADR-000168), once reviewed, findings fixed and CI fully green: (1) code bugs (with a regression test), tests, speed (measured before/after), docs, maths proofs; (2) audit findings of these kinds; (3) obvious errors in existing lessons, tasks, translations; (4) small visual bugs, same style; (5) new tasks and translations in the existing style for existing topics; (6) security fixes that only close a hole and change nothing for the student. Also UL FMF physics lessons (j, 2026-12-30).
- Always j's card: new look, new features, new lessons, tutor instructions, prices, payments and anything that costs, personal data and deleting data, anything going to people or the public. When unsure, a card.
- PRs marked NE ZDRUŽI (incl. #934 and the closed #646) never merge without j's explicit decision.
- CI state: `node scripts/ci-stanje.mjs <PR|SHA>`.

## Code
- Tests go in `test/<area>/`, never directly in `test/` (`test/zvezek-*.test.js` stay for now); helpers in `test/pomocniki/`, data in `test/fixtures/`.
- Move files only with `node scripts/premakni.mjs <from> <to>`; check wildcard paths by hand.
- New code files have at most 1,500 lines; files in `test/skripte/velikost-meje.json` may not grow. Put new code in a new module next to a big file.
- The app name comes from `brand.json`; old names only in compat code that reads `legacy` (`test/accounts/ime.test.js`). Rename only with `node scripts/preimenuj.js <Ime>` (read its header). »Evklid« is also a maths word: never mass-replace it.

## Content
- Lessons: format in `content/lessons/README.md`, prompts from `node scripts/vsebina/lesson-brief.js [--review|--read] <ids>`, check with `node scripts/vsebina/check-lesson.js -q <files>`. Written and reviewed by Opus (or Fable), never Sonnet.
- New or changed UI strings only for `LIVE_UI_LANGUAGES` (sl, en, de, hr, it, hu); other `public/i18n/ui/*.json` are frozen until j unfreezes them.
