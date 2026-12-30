# Token rules for every thread and agent

Written in English on purpose: it is read by agents, and English needs fewer tokens than Slovenian.

## 0. Quality comes first (j, 2026-10-29)

Save tokens only where lesson quality stays the same. Never to save tokens:
- drop the second-Opus review, the recalculation of every worked example, or the quiz-key check;
- shorten lessons, remove »Drugače« sections, worked examples or quiz questions;
- switch writers or reviewers to Sonnet or Haiku (Opus or Fable only; Opus is the default).

Everything below cuts waste (re-reading, idle turns, long replies), not content. A terse style is for agent replies, relays and reports, never for student-facing text (lessons, practice tasks and hints, games, the tutor's explanations).

## 1. Never read these whole

| File | Size | Use instead |
|---|---|---|
| `server/vsebina/university-extra.js` | 1.1 MB (~400k tokens) | `node scripts/vsebina/lesson-topic.js <id>`, `node scripts/vsebina/fakultetne-lekcije.js --json --n 16` |
| `docs/predmetniki-*.md` | 17–118 KB | `grep -n` for the one course you need |
| `content/references/*.json` | >150 KB | `grep` / a `node -e` filter |
| `server/vsebina/university-data.js`, `server/vsebina/curriculum-data.js` | 30–60 KB | the two scripts above |
| other lessons in the same path | ~5k tokens each | `previousSummaries` in the `lesson-topic.js` output |

Read a big file only with `offset`/`limit` or `grep -n`, never twice in one agent.

## 2. Lesson writer agents

- The whole prompt of a writer agent is the output of `node scripts/vsebina/lesson-brief.js <id> <id>`: it already holds the rules of §2, `docs/kakovost.md` §1/§1b and the topic JSON (`previousSummaries`, goals, demos, `form` plan). `--review <ids>` is the reviewer brief, `--read <ids>` the third-pass reader brief. The orchestrator passes only the ids in the workflow args; the agent's first step runs the script itself and follows it (workflow args shrink from ~100 KB to ~2 KB per batch). Do not write briefs by hand and do not add the README or exemplar text to the prompt. Agents do not explore the repo beyond that.
- Give each writer **2 related topics** (same path, adjacent in the learning path). The fixed cost of an agent (system prompt, tools, reading the format and exemplar) is then paid once for two lessons. Do not go above 3.
- Read at most: `content/lessons/README.md` (format) and `exemplar` (style, `content/lessons/FIZ-OS-9/upor-in-ohmov-zakon.md`). Use `previousSummaries` for what the student already knows; open a sibling lesson only if a summary is missing and it is truly needed.
- Keep the writing brief in the workflow script short (aim ≤ 400 words): level, j's rules (Podatki/Iščemo in every worked example, formula only in `:::formula`, Slovenian terms, decimal comma, »avtor: AI«, no »PhET«), the topic JSON. Do not paste README or the exemplar into the prompt as well as letting the agent read it.
- Write each file with one `Write`. Check numbers with one `node -e` call (cheaper and more reliable than mental arithmetic). Run `node scripts/vsebina/check-lesson.js -q <files>` once; fix failures with `Edit`, not a rewrite. Do not `cat` the file back.
- Final reply to the orchestrator: ≤ 3 lines per lesson (`OK <id>, <words> besed` or what is unresolved). No lesson text in the reply.

## 3. Reviewer agents (second Opus, keep it)

- Give each reviewer **2 lessons** (3 only for diff-only raise reviews), effort `high`, and only: the file paths, the topic level (path label + goals), and the checklist below. No exemplar, no README.
- Run `node scripts/vsebina/check-lesson.js -q <files>` first; the format, LaTeX and every pure-number step (`$37 \cdot 7 = 259$`) are then already checked (the checker prints how many steps it recomputed and fails on a mismatch), so the reviewer reads for content only.
- Checklist: the remaining numbers in worked examples recomputed (substitutions, rounding, units and significant figures; batch them into one `node -e`); every »+« quiz answer truly correct and every »-« truly wrong; level fits the path (nothing not yet taught); Slovenian terminology; »Podatki« lists all given data.
- Fix with small `Edit`s. Never rewrite the whole file. Reply: `<id>: N popravkov – <5–10 words each>`, ≤ 5 lines per lesson.
- For upgrading old lessons to the new format: run the checker first and fix only what it and the checklist flag; keep correct text as it is.
- Old lessons raised to the new bar (new `:::premisli`, `~` lines, 5th quiz question, faded example) get a second pass too: one reviewer per 3 raised lessons reads only `git diff origin/main -- <files>` and checks quiz keys, `~` lines, premisli answers, new numbers and level. The checker verifies arithmetic only; wrong quiz keys are where the earlier errors were.

## 3b. Reader agents (third pass, j 2026-10-29: everything in the app is reviewed three times)

- Every new lesson gets a third pass after the reviewer: an Opus »student's eyes« reader, prompt = `node scripts/vsebina/lesson-brief.js --read <ids>`, **2–3 lessons per reader** (one reader per writer pair), default effort, small `Edit`s only (clarity, premisli and faded step that really make the student think, not monotone per `docs/kakovost.md` §1b, flow, phone). It never changes numbers or quiz keys; it reports doubts instead.
- Readers report doubts about numbers or quiz keys as `DVOM:` lines instead of editing. Before the commit the orchestrator checks each one (one `node -e`, or the two lines around it) and fixes or dismisses it.
- Raised old lessons already have three passes (original writer, raise writer, diff-only reviewer): no extra agent.
- Run it as the third stage per pair (writer → reviewer → reader), within the limit of 2 agents at a time (§4).
- Code PRs follow `docs/pregled.md` (pass 1 `npm test` + UI smoke test, passes 2 and 3 by reviewer agents; small fixes need pass 1 plus one reviewer, j 2026-11-04).

## 4. Orchestrator (the thread itself)

Each tool call resends the thread's whole context (200–400k tokens in threads that run for days), so fewer calls matter most here.

- **At most 2 subagents per thread at a time** (j, 2026-12-29: »Najvec 2 subagenta na nit«). This also holds for lesson batches and replaces every earlier number. No many-agent workflow unless j asks for one.
- One wake = launch the work, end the turn. Do not poll; you are notified. Keep scheduled wakes rare.
- All threads and j's own Claude share the 5-hour and weekly limits. Before a lesson batch, call `get_session` (claude-code-remote MCP, no arguments) and read `external_metadata.rate_limit_info`: `allowed` → start; `allowed_warning` or `rejected` → skip the batch (one cut off mid-way wastes its agents), and on `rejected` stop until `resetsAt`. Leave enough for review passes 2 and 3; a thread that cannot finish them pushes its work to its branch and does not merge.
- Faks lessons are written only by coordinator B: first all of physics at UL FMF (88 topics; j, 2026-12-29, merged without a card after all reviews: ADR-000155), then the 237 topics in at least 5 programs, most programs first (j, 2026-12-24; `node scripts/vsebina/fakultetne-lekcije.js --json`, `programs` ≥ 5; briefs: `docs/fakultetne-lekcije-navodila.md`); other threads leave them alone.
- Any number of feature threads may work at the same time (j, 2026-11-03).
- Put several steps into one Bash call, never paste large outputs, file contents or earlier messages into the thread, replies or agent prompts; pass paths and ids. Agents reply with results only: no preamble, no recap of the brief.
- Message another thread only with a result, a question or a blocker, never an acknowledgment alone: it re-reads its whole context on every step.
- Do not read lesson files, memory files or old thread messages to report on a batch; use the agents' short replies.
- After the batch, one command: `node scripts/vsebina/check-lesson.js -q $(git diff --name-only origin/main -- content/lessons) && npm test 2>&1 | tail -6`, then one command for `git add/commit/push`.
- At most one short reply per batch (≤ 60 words), none for routine steps. Write memory only when something new is decided, and update the existing file instead of adding a new one.

**Handing over to a new thread** (j, 2026-11-03), when the thread still has work and its context is over about 200k tokens (`get_session` → `external_metadata.context_usage.used_tokens`; check when starting a new task):
1. The old thread saves its work record with `node scripts/spomin.mjs zapisi "<thread>" …` (public repo: nothing private); only what cannot be public goes to `/mnt/project-files/predaja/<thread-title-in-kebab-case>.md`. Together they hold: the goal; j's decisions with dates and message ids; open work and the next step; cards still waiting for j; PRs and branches; artifacts and links; its scheduled wakes (id, time, what each does); pitfalls; the memory files it maintains.
2. It finishes a PR that a scheduled wake already started, disables its scheduled wakes (`update_trigger` with `enabled: false`), sends the file path to the coordinator and stops.
3. The coordinator opens a thread with the same goal and title and gives it the path. The new thread runs `node scripts/spomin.mjs zacni "<thread>"`, reads the handover and memory, not the old thread's history, recreates the scheduled wakes and re-posts open cards.

## 5. Model and effort

- Opus writes and reviews (j's rule). Fable may do the second review of the hardest lessons (competition topics, faks 3rd year and up, proofs, numerics): at most 2 Fable reviewers per batch, because Fable has its own smaller weekly counter on j's Usage screen. Never Sonnet or Haiku for content.
- Writers run at the default effort; reviewers at `high` (numbers are still verified with `node -e`, effort buys a more careful reading of level and reasoning).
- Do not tell agents to shorten or compress their reasoning: the effort setting controls it, and lesson quality depends on it.
- Effort of the agents a thread launches outside lesson batches: `high` for features and hard bugs, `medium` for small or routine work, `max` only when j asks; agents in lesson batches keep the levels above. A thread's own model and effort are j's choice; the coordinator may suggest them when it opens a thread. Threads and agents (j, 2026-12-22): Sonnet 5.6 by default; Opus 5.6 for 3D, content, mathematics and reviews; review passes 2 and 3 are never Sonnet (`docs/pregled.md`). Apart from the Fable uses that this file or `docs/pregled.md` allows, use Fable only when j asks, because it costs 2.5 times as much as Opus.

## 6. App runtime cost (the tutor)

Already done in PR #26 and #47 (see `docs/stroski-ai.md`): Haiku by default, Opus only for »Razloži podrobneje«, static system prompt cached with 1 h TTL, history trimmed, reuse/hint answers without a model. When changing `prompts/system_prompt.md`, keep everything above `<!-- EVKLID:NASTAVITVE` byte-identical for all students, or the cache stops working.

For new API calls: static instructions first, the per-request part last; add `cache_control` only where the static prefix is longer than the model's minimum cacheable length and repeats within the cache lifetime. Jobs on the API key that send many independent requests use the Message Batches API at half price, as `scripts/vsebina/generate-lessons.js` and `scripts/vsebina/generate-explanations.js` do; this does not replace the §2–§4 lesson pipeline and its three passes.
