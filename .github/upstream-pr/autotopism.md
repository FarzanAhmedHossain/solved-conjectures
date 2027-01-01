This formalizes Sections 1 to 3 of the repository's own partial result on [signed autotopism strata for the Alon–Tarsi conjecture](https://github.com/1337isnot1337/solved-conjectures/blob/291090c1283122efd8e7ad889ff9eae764dfcfec/results/alon-tarsi-autotopism-signed-strata/PROOF.md). The conjecture remains open.

[`AutotopismStrata.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/291090c1283122efd8e7ad889ff9eae764dfcfec/lean/Conjectures/AutotopismStrata.lean) proves:

- if all cycles of the row and column permutations of an autotopism are even, the sign of every fixed square is `(sgn α · sgn β)^(n/2)`;
- the legality criterion for lifts of a cyclic quotient skeleton, and divisibility of their number by `d^components`;
- a legal lift forces label sum zero modulo `d` on every component;
- for `d = 2`, the count is `2^components` when every component has even label sum and zero otherwise.

Not formalized: that every equivariant square has this form, the explicit skeletons, and the subclass count of Section 4. The status is partial. See the [scope](https://github.com/1337isnot1337/solved-conjectures/blob/291090c1283122efd8e7ad889ff9eae764dfcfec/results/alon-tarsi-autotopism-signed-strata/FORMALIZATION.md), which also records the search for existing Lean.

Checks run locally: `scripts/verify_lean_target.py` on the main theorems (strict source, standard axioms only, stock-kernel replay), `check_readme_verification.py` and `check_lean_docs.py`. The full `scripts/verify_lean.sh` and hosted math rendering were not run locally. No independent review. No ranked README row changes.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
