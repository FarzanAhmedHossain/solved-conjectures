## Summary

Adds a Lean proof of the smooth square-root example in [`results/erdos-263-dyadic`](https://github.com/1337isnot1337/solved-conjectures/tree/main/results/erdos-263-dyadic), a partial result on Erdős 263(i) (issue 1377).

**Main theorem:** `Erdos263Dyadic.irrational_sum_floor`. The statement is in the Lean excerpt below. It covers every real c > 0, rational or irrational. `summable_inv_b` proves the series summable, so the `tsum` is the genuine sum.

**Lean excerpt**

```lean
theorem irrational_sum_floor (c : ℝ) (hc : 0 < c) :
    Irrational (∑' n : ℕ,
      (1 : ℝ) / (⌊(2 : ℝ) ^ (2 ^ n) * (1 + c / Real.sqrt ((n : ℝ) + 1))⌋ : ℝ))
```

The proof follows the [short proof](https://github.com/1337isnot1337/solved-conjectures/blob/main/results/erdos-263-dyadic/algebraic-approximation.md), with one change: Ridout's theorem and height machinery, which Mathlib lacks, are replaced by a self-contained Liouville inequality `liouville_res`. That inequality is proved from the product formula for the resultant over ℂ. The steps are:

- Doubling: $v_{4n+3}=(v_n+1)/2$.
- Integer tails under rationality.
- Approximate roots of a degree-16 polynomial.
- Exact squaring and halving relations for large n.
- A rigidity argument over the complex conjugates.
- Endgame: $(N+1)(N+2)$ would have to be a rational square, which it is not.

**Scope.** The status row is **Partial**, because the entry's other theorems remain written: the $O(\exp(-n^\theta))$ tolerance, the power-logarithmic families, other algebraic bases, the recurrence criteria and the spacing and gap estimates. The unrestricted 263(i) is not claimed.

There is one file, `lean/Conjectures/Erdos263Dyadic.lean` (2,039 lines), with narrow Mathlib imports. It has no `sorry`, custom axioms, `native_decide` or `set_option`. `#print axioms` gives `[propext, Classical.choice, Quot.sound]` for both audited names.

## Integration

- Registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` (2 names) and `scripts/verify_lean.sh`.
- Moved the status row from `docs/lean-status-written.md` to `docs/lean-status.md` as **Partial**.
- Updated the landing page's `Lean status` line, `review.md`'s status sentence, `CONTENTS.md`, `docs/verification.md` and `HISTORY.md`. Added `results/erdos-263-dyadic/FORMALIZATION.md`.

## Checks run locally

- `lake build Conjectures.Erdos263Dyadic` succeeded (2998 jobs) under the default `-M4500`. The file compiles with `-DwarningAsError=true`.
- An adversarial review recompiled the file, audited the axioms and checked faithfulness. A divergent `tsum` would be 0, and `Irrational 0` is false, so the statement cannot hold vacuously.
- `check_readme_verification.py`, `check_lean_docs.py`, `test_build_site.py`, `build_site.py` + `check_site.py _site`, `test_verify_lean_config.py`, `test_lean_workflow.py`, `plan_accepted_lean.py --self-test` and the scripts unittest suite all passed. `check_github_math.py` could not run locally (no access to GitHub's Markdown API), so it is left to CI.
- Before opening this PR I checked `main` and all open PRs: no other PR adds a Lean development for this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
