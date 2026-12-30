# Triple review: every change is checked three times

j (2026-10-29): »Naj bo vsaka stvar in element v aplikaciji trikrat pregledan.« Every feature, screen,
task, game, text and lesson is reviewed three times before it reaches students. English on purpose:
agents read this file (see `docs/token-rules.md`). The bar each pass checks against is `docs/kakovost.md`
(content) and `docs/oblikovanje.md` (look).

Small fixes get one reviewer instead of two (§1, last paragraph; j, 2026-11-04).
Who may merge without a j card (verified code fix B1b, efficiency change B1a), file ownership and the done criteria: `docs/koordinacija.md`.

The author's own checking does not count as one of the three passes. Pass 1 is automatic; passes 2
and 3 are separate reviewer agents (Opus, or Fable for the hardest content; never Sonnet or Haiku) that did not write the change and start from a fresh context with only the diff, the
commands below and the checklist of their lens.

## 1. Code and UI changes (every PR that touches `public/`, `server/`, `prompts/`, `scripts/`)

**Pass 1 – automatic (must be green before passes 2 and 3):**
- **Green CI on the PR** (j, 2026-11-06). `.github/workflows/testi.yml` runs on every PR and push to main:
  `testi` (`npm test`, Chromium + WebKit, in 8 parallel parts `testi (N/8)` split by measured file duration: `scripts/razdeli-teste.mjs`, `test/trajanja.json`; j 2026-11-21, 2026-12-01), `preveri`
  (`node scripts/preveri-aplikacijo.cjs`, in 4 parallel parts `preveri (racunalnik-1|racunalnik-2|telefon|racuni)`; `--samo racunalnik` still runs the whole desktop flow),
  `hrosci` (`node scripts/preverjanje/najdi-hrosce.mjs`: duplicate keys in code and translations, no AI) and `tipi`
  (mobile TypeScript) and `lekcije` (`node scripts/vsebina/check-lesson.js -q --strogo` over all lessons with SymPy: always
  on push to main; on a PR only when lessons, the checker or its imports changed, otherwise only checkout and diff, ~15 s;
  also nightly in `matrika-nocna.yml`; `--strogo`/`CI=true` = exit 2 when SymPy is missing or stops mid-run), in test mode with no secrets. `testi` and `preveri` are summary jobs: green only when all
  their parts are. Read the result with
  `gh api repos/jakobskerbis/evklid/commits/<sha>/check-runs -q '.check_runs[]|"\(.name) \(.status) \(.conclusion) \(.output.annotations_count) \(.id)"'`
  (all `completed success`); on failure the run's artifacts hold the log and screenshots per part
  (`testi-dnevnik-N`, `preveri-posnetki-<part>`; `gh api repos/jakobskerbis/evklid/actions/runs/<run>/artifacts`).
  A new push to a PR cancels its old run (a new commit on main likewise cancels the older main run: only the last commit is published).
  **No re-test of the same code on main** (j, 2026-12-01: test time before deploy −75 %): a green PR uploads the artifact
  `preizkuseno-<git tree SHA>` (job `potrdilo`); on push to main the job `predhodno` looks it up and, when the squashed
  commit has the identical tree (main did not move since the PR's last run), the `testi`/`preveri` parts are skipped and
  their summary jobs pass with the reason in the log (`lekcije` too if the PR ran it fully; `hrosci`, `tipi` always run).
  Otherwise the full run as before. New test files get the median estimate; refresh `test/trajanja.json` when parts drift
  (`node scripts/razdeli-teste.mjs --pregled 8`; measurement: each file alone, 3 at a time, then `--iz-meritve`).
- **`annotations_count > 0` on a `testi (N/8)` part = a flaky test**: a failed test file (at most 2 per part)
  passed only on its single retry. Read `gh api repos/jakobskerbis/evklid/check-runs/<id>/annotations` (and that
  part's `testi-dnevnik-N` artifact), then fix the test in the same PR, or write it in the PR body with a reason.
  Green with a retry is not clean.
- Locally (2-core server, under `flock /tmp/evklid-tezko.lock`) run only the affected test files
  (`node --test test/<area>/<name>.test.js`) and screenshots; CI covers the full `npm test` and
  `preveri-aplikacijo.cjs` (it clicks through every tab and main flow on desktop and phone in test mode;
  fails on page errors, console errors, HTTP ≥ 400, horizontal scroll, raw i18n keys).
- when touched: `node scripts/vsebina/preveri-generatorje.js` (0 errors), `node scripts/vsebina/kakovost-nalog.js <prefix>`,
  `node scripts/preverjanje/preveri-simulacije.cjs`, `node scripts/preverjanje/oznake-simulacij.cjs [--samo=^id$] [--tema=dark] [--sirina=1000]`
  (sims: clipped or overlapping text, raw »F_g«, shapes without a colour class, chips named only by colour; target 0), `node scripts/preverjanje/gumbi-na-dotik.cjs [ids]` (sims: no clickable element
  redrawn every frame, or taps on iPad/iPhone do nothing; `gumbi-na-dotik-aplikacija.cjs` for app-wide screens), `node scripts/vsebina/check-lesson.js -q <files>`,
  `node scripts/vsebina/preveri-formule.cjs` (sims, `public/sirina.js` or KaTeX output: no formula may scroll at 360 px),
  `node --test test/skripte/mat-zapis.test.js` (lessons, formula sheets, gradiva, exam papers, generators, `public/i18n/sl.js`
  or the KaTeX pipeline: no unrendered maths; known content hits in `test/fixtures/fiksno/mat-zapis-izhodisce.json` may only
  shrink, `node scripts/vsebina/popis-formul.js --odstrani-popravljene`; never add a key, fix the text)

**Code scope rule (j, 2026-11-19, external review point 42):** a PR that adds a new module (a new `.js` file in
`server/` or a new client module in `public/`) says in its body which existing module it replaces or merges into,
or why none can go. On the 1st of each month run `node scripts/zemljevid-kode.mjs` and commit
`docs/zemljevid-kode.md`; its »Vsote« table is the code size the external review tracks (code and data separately).

**Pass 2 – function (reviewer agent 1):** reads the diff and the code paths it touches, and uses the
feature in the running app (test mode, throwaway `EVKLID_DB`). Checklist: does every button and
input do what it says; state refreshes after the action; back/close/Esc work; empty, error, offline
and slow states; another profile's data never visible; invalid API input returns 4xx not 5xx; no
regression in the flows next to it; a test exists for each server change.
A change that shows a maths claim uses the shared statuses and claim record (`docs/preverjanje.md`) and
never adds its own meaning of »verified« (j, 2026-11-25).

**Pass 3 – look, phone, language and content (reviewer agent 2):** screenshots of every changed screen
at 360×740 and 1280×800, light and dark, Slovenian plus one RTL language (Arabic); the reviewer looks
at them. Checklist: nothing overlaps, clips or scrolls sideways; touch targets ≥ 40 px; contrast AA;
focus visible and keyboard works; icon buttons have `aria-label`; no information only in colour;
every new string has a key in the live languages (`LIVE_UI_LANGUAGES`: sl, en, de, hr, it, hu), none left in
Slovenian in the others; the frozen `public/i18n/ui/*.json` are not touched; a new top tab, menu row or two-panel view works with movable windows,
row reordering and width handles (`docs/oblikovanje.md` »Nove stvari«); correct Slovenian (terms of the school level, decimal comma); any
student-facing maths/physics/chemistry is correct and at the right level.

Each reviewer fixes what it is sure about with small edits (or returns a list), then the author
reruns pass 1. Merge only when all three passes are clean or every open item is written in the PR
body with a reason.

**Small fixes: one reviewer (j, 2026-10-30, widened 2026-11-04).** A small fix is a bug fix or small
tweak to existing code or look (at most about 50 changed lines; no new screen, tab, feature or game;
CSS, layout, UI wording and screenshots count as small). Passes 2 and 3 are then one reviewer agent
covering both checklists; it is still a different agent from the author, and pass 1 still runs.
Always two separate reviewers, whatever the size: anything touching money, prices, AI usage or cost,
accounts, personal data, the tutor prompt, or student-facing content (lessons, exercises, papers,
simulations, videos, experiments, maths/physics/chemistry text) (j, 2026-10-30: the second and third
reviews keep catching money and cost bugs there). When unsure, treat it as big.

## 2. Lessons (`content/lessons/**`)

1. automatic: `node scripts/vsebina/check-lesson.js -q` (format, LaTeX, every pure-number step recomputed);
2. second Opus reviewer: numbers, quiz keys and `~` lines, level, terminology (`lesson-brief.js --review`);
3. third Opus reader (student's eyes, not numbers): reads the lesson as a student of that level would
   and checks that it is clear, not monotone and not the same shape as its neighbours on the path
   (`docs/kakovost.md` §1b), and that every `:::premisli` and the faded example make the student
   think. Brief: `node scripts/vsebina/lesson-brief.js --read <ids>` (3 lessons per reader, effort default,
   small `Edit`s only, never numbers or quiz keys); stage described in `docs/token-rules.md` §3b.

## 3. Tasks, sims, games, exams (content written as code or data)

1. automatic: `preveri-generatorje.js` (40 seeds × 3 levels), `kakovost-nalog.js`, `preveri-simulacije.cjs`, `npm test`;
2. reviewer 1 (Opus): samples generated tasks at every level and recomputes answers with `node -e`;
   checks hints, `mistakes.why`, units, rounding, level;
3. reviewer 2 (Opus): plays the game / sim / exam in the app on phone width and checks the pedagogy
   against `docs/kakovost.md` §2–§3 and `docs/igre-smernice.md`.

## 4. Whole-app review

Besides per-PR reviews, the whole app gets the three passes as one sweep: one reviewer agent per lens
(function; look/phone/i18n; content/pedagogy; at most 2 at a time), then one independent verifier agent that rereads all their fixes.
Repeat the sweep after any large change (new tab, new design version) and at least before each
public step (teacher pilot, open beta).

## 5. Samodejni pregledi brez AI

Štirje brezplačni pregledi, ki ne kličejo AI in ne stanejo nič (j, 2026-11-08):

- **Dependabot** (`.github/dependabot.yml`): ob ponedeljkih en PR za npm in en za GitHub Actions (vse minor/patch skupaj,
  največ 3 odprti). Varnostni popravki pridejo kot ločeni PR-ji. `mobile/` je namenoma izven (Expo SDK posodabljamo skupaj).
  Dependabot posodablja tudi SHA-pripete akcije. Zanj veljajo tri pregledi kot za vsak PR; posodobitve brez dotika kode
  veljajo za majhne popravke.
- **CodeQL** (`.github/workflows/codeql.yml`, nastavitev `.github/codeql/codeql-config.yml`): JavaScript, vprašanja
  `security-extended`, ob PR v main, ob združitvi v main in ob ponedeljkih. Izidi: GitHub > Security > Code scanning
  (če ga repozitorij še nima vklopljenega: Settings > Advanced Security). Velikih ustvarjenih podatkov (npr.
  `server/vsebina/university-extra.js`, generatorji nalog, `public/i18n`) ne pregleduje.
- **Iskalnik hroščev** (`scripts/preverjanje/najdi-hrosce.mjs`, posel `hrosci` v `.github/workflows/testi.yml`, j 2026-11-15): ob
  vsakem PR in združitvi v main poišče podvojene ključe v predmetih v `server/`, `public/`, `scripts/`, `sim/`
  in v prevodih (`public/i18n/sl.js`, `public/i18n/ui/*.json`). Ročno: `node scripts/preverjanje/najdi-hrosce.mjs`.
- **Straža** (`.github/workflows/straza.yml`, `scripts/straza.mjs`): po urniku (GitHub ga zažene na ~5–10 ur; izpad javi UptimeRobot, docs/spremljanje.md) in po delovnem toku »Render«
  preveri živo spletišče (domena iz `brand.json`): `/healthz`, `/healthz/stanje`, domačo stran, `app.js`, JSON
  3D atlasa in `/api/config`. Samo GET, brez prijave, računov, AI in pisanja. 20 s na preizkus, ob napaki en
  ponovni poskus čez 30 s. Če preizkus ne uspe, delovni tok pade, GitHub pošlje e-pošto, v dnevniku pa je slovenski
  povzetek. Ročno: Actions > Straža > Run workflow, ali `node scripts/straza.mjs`. Javnih vsebinskih API-jev
  (lekcije, formule) brez prijave ni, zato so preverjene le statične datoteke in `/api/config`. Kaj v
  `/healthz/stanje` podre Stražo (strošek AI, preizkus kopije, e-pošta, pomnilnik): `docs/spremljanje.md`.
