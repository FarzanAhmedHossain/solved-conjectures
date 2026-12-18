## Summary

Adds a complete Lean formalization of the written partial theorem in [`results/letac-unfair-dice`](https://github.com/1337isnot1337/solved-conjectures/tree/main/results/letac-unfair-dice) (Green, Problem 28; issue 1491).

**Main theorem:** `LetacUnfairDice.letac_unfair_dice_two_representations`. Let p and q be finitely supported, nonnegative real laws on ℤ, each summing to 1, and let the law of the sum be their convolution. Suppose that law is constant on its support and every integer has at most two representations i + j with (i, j) ∈ supp p × supp q. Then p and q are uniform on their supports, and every attainable sum has exactly one representation.

- Covers arbitrary finite supports with gaps and arbitrary real probabilities, as in the written theorem. The unrestricted Letac conjecture (three or more representations of some sum) is not claimed.
- Module `lean/Conjectures/LetacUnfairDice.lean` plus 9 submodules under `lean/Conjectures/LetacUnfairDice/` (about 3,400 lines). They follow the written proof: partners, the rectangle lemma, the Mahler-measure case $a+b=1$, and the two counting arguments for $a+b<1$.
- No `sorry`, custom axioms or `native_decide`. `#print axioms` gives `[propext, Classical.choice, Quot.sound]` for the main theorem and for `Setup.not_hasFrac` and `Setup.reps_card_le_one`.

## Integration

- Registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` (3 names) and `scripts/verify_lean.sh`.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as **Complete**. Also updated: the landing page's `Lean status` line, `CONTENTS.md`, `docs/verification.md` and `HISTORY.md`. Added `results/letac-unfair-dice/FORMALIZATION.md`.
- No README Results row changes, because this is a partial result.

## Checks run locally

- `lake build Conjectures.LetacUnfairDice` succeeded (3768 jobs) under the lakefile's default `-M4500`. Every file compiled with `-DwarningAsError=true`.
- An adversarial review recompiled the files, audited the axioms and checked faithfulness against the written theorem (independence is modeled by the convolution in `sumLaw`).
- `check_readme_verification.py`, `check_lean_docs.py`, `test_build_site.py`, `build_site.py` + `check_site.py _site`, `test_verify_lean_config.py`, `test_lean_workflow.py`, `plan_accepted_lean.py --self-test` and the scripts unittest suite all passed. `check_github_math.py` could not run locally (no access to GitHub's Markdown API), so it is left to CI.
- Before opening this PR I checked `main` and all open PRs: no other PR adds a Lean development for this result.

The written proof and its review status are unchanged; this adds Lean verification only.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
