## Summary

Adds a **partial** Lean formalization of [`results/grekos-typical-order`](https://github.com/1337isnot1337/solved-conjectures/tree/main/results/grekos-typical-order) (rank 66, issue 1575). It proves the upper bound unconditionally.

The setup uses `Set ℕ` with the pointwise sumsets `h • A`:
- `order A` is the least positive h with `h • A` cofinite, and `⊤` if none exists.
- `typicalOrder A` is the `limsup` of `order (A \ {a})` as a → ∞ in A.
- `S h` is the supremum of `typicalOrder A` over all A with `order A ≤ h`.

**Upper bound, proved:**
- `at_most_two_bad` and `bad_ncard_le_two`: if `3 • A` is cofinite, at most two elements a ∈ A make `5 • (A \ {a})` non-cofinite. This is the comparison argument of [upper.md](https://github.com/1337isnot1337/solved-conjectures/blob/main/results/grekos-typical-order/upper.md).
- `typicalOrder_le_five` and `S_three_le_five`: $S(3)\le 5$.

**Lower bound, hypothesis only:** the construction of [lower.md](https://github.com/1337isnot1337/solved-conjectures/blob/main/results/grekos-typical-order/lower.md) and its supporting pages pairs.md, gap.md and finite.md is not formalized. `LowerBoundBasis A` states exactly what that construction produces. `typicalOrder_eq_five_of_lowerBoundBasis` and `S_three_eq_five_of_lowerBoundBasis` derive $S(3)=5$ from its existence.

**Scope notes.** The source uses integer sets bounded below. Restricting to subsets of ℕ gives the same $S(h)$ by translation, but that reduction is a paper argument and is not formalized; FORMALIZATION.md says so. The status is **Partial**, and README entry 66 changes from ⬜ to 🟡.

There is one file, `lean/Conjectures/GrekosTypicalOrder.lean` (424 lines), with narrow imports. It has no `sorry`, custom axioms or `native_decide`. `#print axioms` gives `[propext, Classical.choice, Quot.sound]` for all 6 audited theorems.

## Integration

- Registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` (6 names) and `scripts/verify_lean.sh`.
- README Results entry 66 changes from ⬜ to 🟡. The rank and order are unchanged.
- Moved the status row from `docs/lean-status-written.md` to `docs/lean-status.md` as **Partial**.
- Updated the landing page's `Lean status` line, `CONTENTS.md` (Partial), `docs/verification.md` and `HISTORY.md`. Added `results/grekos-typical-order/FORMALIZATION.md`.

## Checks run locally

- `lake build Conjectures.GrekosTypicalOrder` succeeded (1026 jobs) under the default `-M4500`. The file compiles with `-DwarningAsError=true`.
- An adversarial review recompiled the file, audited the axioms and checked faithfulness. It confirmed that `LowerBoundBasis` matches lower.md word for word and that the partial label is accurate.
- `check_readme_verification.py`, `check_lean_docs.py`, `test_build_site.py`, `build_site.py` + `check_site.py _site`, `test_verify_lean_config.py`, `test_lean_workflow.py`, `plan_accepted_lean.py --self-test` and the scripts unittest suite all passed. `check_github_math.py` could not run locally (no access to GitHub's Markdown API), so it is left to CI.
- Before opening this PR I checked `main` and all open PRs: no other PR adds a Lean development for this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
