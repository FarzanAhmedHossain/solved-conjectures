## Summary

Contributed from the fork [FarzanAhmedHossain/solved-conjectures](https://github.com/FarzanAhmedHossain/solved-conjectures). Adds a Lean 4 formalization (Lean 4.35.0, pinned Mathlib) of the written [Carlet linear-structure result](https://github.com/1337isnot1337/solved-conjectures/tree/main/results/carlet-apn-linear-structures). Before this PR it was listed as "Not formalized".

- **Theorem 1 (Carlet's Open problem 1).** `CarletAPNLinearStructures.carlet_open_problem_1`: for every APN map on $\mathbb F_2^n$, $\gamma_F$ has a linear structure exactly when $n=2$, and then exactly one. The Sidon key lemma is `sidon_pairSums_no_period`.
- **Theorem 3.** `theorem3`: for $n\ge 3$, every nonzero translation changes at least $4\cdot 2^n$ entries. `theorem3_vertical_six` gives $6\cdot 2^n$ for vertical shifts when $\sum F=0$, and `theorem3_cube_sharp` gives equality for $x^3$ on $\mathbb F_8$.
- **Theorem 2.** `theorem2`, in dimension $2m\ge 4$:
  - the non-bent masks affinely span the space, stated in hyperplane form;
  - there are at least $2^m-1+m$ non-bent masks;
  - there are at most $2^n-2^m-m$ bent masks;
  - no affine hyperplane consists only of bent masks.

  `theorem2_cube_sharp` checks $x^3$ on $\mathbb F_{16}$.

The new modules are `lean/Conjectures/CarletAPNLinearStructures.lean` and `CarletAPNLinearStructuresBounds.lean`. They are registered in `lean/Conjectures.lean`, the `ProofAudit.lean` required list and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and the README emoji, `CONTENTS.md`, landing page, verification guide and `HISTORY.md` are updated. A new `FORMALIZATION.md` gives the scope. Ranking is unchanged.

## Duplicate check

Before opening, I checked `main` and every open PR head from #2560 to #2584, including #2579 and the large Lean PR #2580. None adds Lean for this result, and `docs/lean-status-written.md` lists it as "Not formalized" on all of them.

## Checks run locally

- `lake build Conjectures.CarletAPNLinearStructuresBounds` passes under the default `-j1 -M4500`. `#print axioms` on every main theorem shows only `propext`, `Classical.choice` and `Quot.sound`. There is no `sorry`, `native_decide` or custom axiom.
- An independent agent review found no mathematical issues; two documentation nits were fixed.
- These passed: `check_readme_verification.py`, `check_lean_docs.py`, `test_build_site.py`, `build_site.py`, `check_site.py`, `test_verify_lean_config.py`, `test_lean_workflow.py` and `plan_accepted_lean.py --self-test`.
- Left to CI:
  - `check_github_math.py`: its GitHub rendering API was unavailable.
  - The full `verify_lean.sh` package gate.

## Review

No independent human review. Please check the formal statements against the written theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
