## Summary

Partial Lean formalization of the [results on Pereira–Plosker’s trumping conjecture](results/pereira-plosker-trumping/), with no assumed theorem. Everything in the main proof, the counterexample note and the Dini note is covered except the items listed below.

- `countable_catalyst_iff`: for countable probability vectors $`x,y`$ of finite entropy with different positive entries, a probability vector $`c`$ with $`x\otimes c\prec y\otimes c`$ exists exactly when $`H(x)\gt H(y)`$ and $`\sum x_i^s\lt\sum y_i^s`$ for every $`s\gt1`$.
- `countable_catalyst_iff_of_slope`: the version for infinite entropy with a finite boundary slope.
- `GenDirichlet.hasPositiveMultiplier_iff`: the multiplier criterion for real generalized Dirichlet series, in both directions.
- `conjecture_false_halfPlane` and `exists_vector_counterexample`: the conjecture fails when a simple zero is read through the derivative from the closed half-plane, also for differences of power sums of two probability vectors.
- `exists_vector_counterexample_of_modulus` and `conjecture_dini`: the Dini condition is sharp among concave moduli.
- `conjecture_holomorphic`: the conjecture holds at a simple zero of a holomorphic extension.

The source does not say what a simple zero means at the boundary, so the Lean statement takes that convention as a parameter.

**Not formalized:** the [note on catalyst entropy](results/pereira-plosker-trumping/catalysts.md) the remark that both constructed vectors have infinite entropy, and multipliers given by arbitrary finite positive measures. See [FORMALIZATION.md](results/pereira-plosker-trumping/FORMALIZATION.md).

## Checks

- `lake build` of the new code succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The code is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with twenty new modules. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The README emoji changes from ⬜ to 🟡, and the CONTENTS row is updated. The result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `4ecd83cc04`. The local repository validators pass. `check_github_math.py` is left to CI.
- `docs/lean-status.md` has 555 bytes left under its 200 KiB limit on `main`, and this row takes 345 to 375. This PR fits on current `main`, but only one of my open PRs can merge before that page needs splitting.
- An agent reviewed the formalization adversarially against the written proof. Material added or changed afterwards got a second agent review. Neither found a faithfulness defect in the Lean statements. The second found small wording errors in FORMALIZATION.md, now corrected. This is not independent human review.
- Duplicate check: I checked upstream `main`, the `research` branch, PR #2580 and every PR head from #2708 through #2733. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
