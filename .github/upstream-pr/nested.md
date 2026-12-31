This formalizes part of the repository's own result on [nested-label packings for the Gyárfás–Lehel conjecture](https://github.com/1337isnot1337/solved-conjectures/blob/a49e510eb0a8adc6e6edd3d5208081d3acfcdd31/results/gyarfas-lehel-nested-label-packing/PROOF.md). The conjecture remains open.

[`NestedLabelPacking.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/a49e510eb0a8adc6e6edd3d5208081d3acfcdd31/lean/Conjectures/NestedLabelPacking.lean) proves:

- each nested profile is a tree, and translations pack the trees of orders `2, …, n` into `K_n` exactly when the tournament of comparison bits is transitive;
- with reflections, exactly when the reflection bits solve the parity equations of the triples, and a packing then uses every edge;
- with alternating words for the smaller trees, a choice exists exactly when the largest word alternates before its final constant run;
- the two-row obstruction for every `n ≥ 5`.

Not formalized: the correspondence between profiles and caterpillars (so the broom identification), the running time, the two-direction formulation with its order 7 and 8 example, and the double broom and spider supplement. The status is partial. See the [scope](https://github.com/1337isnot1337/solved-conjectures/blob/a49e510eb0a8adc6e6edd3d5208081d3acfcdd31/results/gyarfas-lehel-nested-label-packing/FORMALIZATION.md), which also records the search for existing Lean.

Checks run locally: `scripts/verify_lean_target.py` on the six main theorems (strict source, standard axioms only, stock-kernel replay), `check_readme_verification.py` and `check_lean_docs.py`. The full `scripts/verify_lean.sh` and hosted math rendering were not run locally. No independent review. No ranked README row changes.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
