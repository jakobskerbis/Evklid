# REV-03: independent holdout protocol (offline only)

The development authors must not choose, see or tune against the held-out cases before the implementation and the acceptance rules are frozen. The reviewer must independently author and mathematically justify each label, preferably without copying the repository test templates. A hash proves unchanged bytes, not independent authorship.

1. Freeze the core SHA and the integration evaluator SHA. Reviewer retains JSON privately and publishes its SHA-256, case count, topic counts and authorship statement before execution.
2. At least 120 cases: at least ten each of enacbe, neenacbe, odvodi, primitive, trigonometrija, domena, ekvivalence, dvoumnost, nepodprto. At least 30 true, 30 false, 20 must-abstain. Include substantially different structures, boundary conditions, malformed and ambiguous inputs; do not merely change constants in development templates.
3. Each row has topic, claim (PV schema, id holdout-N, no pre-existing evidence, izid nepreverjeno), justification (independent derivation), and exactly one of truth (drzi/ne_drzi) or expected (brez_sodbe). Reviewer checks semantic overlap as well as exact overlap; evaluator checks exact visible/machine/context duplicates only.
4. Reviewer executes in a clean pinned checkout, within an externally bounded offline environment, with the six existing baseline/development fixtures as exclusions. Example (all fixture arguments are supplied explicitly):

    node scripts/lean-shadow-holdout.mjs core-checkout CORE_SHA private-holdout.json SHA256 scripts/fixtures/lean-shadow-smoke.json scripts/fixtures/lean-shadow-comparison.json scripts/fixtures/lean-shadow-conflict.json scripts/fixtures/lean-shadow-advanced.json scripts/fixtures/lean-shadow-development.json scripts/fixtures/lean-shadow-development-extra.json

5. Predeclared offline research gate: zero incorrect or unsafe decisions and at least 60% labelled coverage overall (development baseline 60%). Report per-topic coverage including zero; this does not certify production readiness or guarantee population accuracy. The reviewer reports raw results and commitment, including failures. Do not retry with changed labels or drop difficult cases.
6. If changes are made after exposure, retire the used holdout into regression tests; require a fresh independently authored holdout before another claim of independent validation.

No actual independent holdout is bundled. Synthetic tests validate the evaluator only. No runtime or automatic promotion.
