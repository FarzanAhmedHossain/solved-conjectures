## Summary

Adds a Lean formalization of the linear bound in [`results/triangle-free-independence-ratio`](https://github.com/1337isnot1337/solved-conjectures/tree/main/results/triangle-free-independence-ratio), a partial result on Davies–Jenssen–Perkins–Roberts Conjecture 1 (issue 1919).

**Main theorem:** `TriangleFreeIndependenceRatio.linear_bound_of_radziszowskiKreher`. Let `G` be a nonempty finite triangle-free `SimpleGraph` on n vertices, with independence number a. Let m be the mean size of a uniformly random independent set, the empty set included. Then $289m\lt n+208a$.

**Corollary:** `four_thirds_of_density_of_radziszowskiKreher`, which gives $a\gt 4m/3$ whenever $a/n\ge 4/35$. `linear_bound_nat_of_radziszowskiKreher` is the cleared-denominator form.

**Dependency.** PROOF.md uses the published, computer-assisted Radziszowski–Kreher minimum edge theorem $e(3,k+1,n)\ge 6n-13k$. Lean takes it as the explicit hypothesis `RadziszowskiKreherBound`: every finite triangle-free graph with independence number at most k has $6\lvert V\rvert\le\lvert E\rvert+13k$. The theorem names carry the suffix `_of_radziszowskiKreher`. Every other step of the residual-graph argument is proved in Lean. That includes the identity `sum_card_avail` and the triangle-free neighbourhood bound `sum_pow_nbr`.

**Not covered:** the simultaneous local extension at arbitrary activities, and the large-girth construction in LIMIT.md. The status row is therefore **Partial**.

There is one file, `lean/Conjectures/TriangleFreeIndependenceRatio.lean`, with narrow imports. It has no `sorry`, custom axioms or `native_decide`. `#print axioms` gives `[propext, Classical.choice, Quot.sound]` for all 3 audited theorems.

## Integration

- Registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` (3 names) and `scripts/verify_lean.sh`.
- Moved the status row from `docs/lean-status-written.md` to `docs/lean-status.md` as **Partial**.
- Updated the landing page's `Lean status` line, `CONTENTS.md`, `docs/verification.md` and `HISTORY.md`. Added `results/triangle-free-independence-ratio/FORMALIZATION.md`.

## Checks run locally

- `lake build Conjectures.TriangleFreeIndependenceRatio` succeeded (1286 jobs) under the default `-M4500`. The file compiles with `-DwarningAsError=true`.
- An adversarial review recompiled the file and audited the axioms. It checked faithfulness, including that `RadziszowskiKreherBound` is not vacuous in form: the reviewer hand-checked it against known Ramsey edge numbers.
- `check_readme_verification.py`, `check_lean_docs.py`, `test_build_site.py`, `build_site.py` + `check_site.py _site`, `test_verify_lean_config.py`, `test_lean_workflow.py`, `plan_accepted_lean.py --self-test` and the scripts unittest suite all passed. `check_github_math.py` could not run locally (no access to GitHub's Markdown API), so it is left to CI.
- Before opening this PR I checked `main` and all open PRs: no other PR adds a Lean development for this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
