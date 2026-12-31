This formalizes part of the repository's own result on [Cereceda's conjecture through independent fibres](https://github.com/1337isnot1337/solved-conjectures/blob/5a645ff30eb5715439db481cafc4e759f3e00f75/results/cereceda-weighted-recoloring-fibers/PROOF.md). The unrestricted conjecture remains open.

[`RecoloringFibers.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/5a645ff30eb5715439db481cafc4e759f3e00f75/lean/Conjectures/RecoloringFibers.lean) proves:

- the exact distance theorem: with a balanced distribution on sections, lifted colourings have the same distance as in the weighted template, and complete joins give such a distribution;
- the dominated-representative normalization and the bound `nL + 2(n − m)`;
- the iterated-identification bound `2A + d` and, for unit prices, `2A ≤ (n − m)(n − m + 1)`.

The chordal and chordal-bipartite move bound of Bonamy et al. is a hypothesis, not formalized. The balance criteria for forests and tree decompositions, the NP-completeness remark, the cyclic example and the chordal substitution theorem are also not formalized. The status is partial. See the [scope](https://github.com/1337isnot1337/solved-conjectures/blob/5a645ff30eb5715439db481cafc4e759f3e00f75/results/cereceda-weighted-recoloring-fibers/FORMALIZATION.md), which also records the search for existing Lean.

Checks run locally: `scripts/verify_lean_target.py` on the seven main theorems (strict source, standard axioms only, stock-kernel replay), `check_readme_verification.py` and `check_lean_docs.py`. The full `scripts/verify_lean.sh` and hosted math rendering were not run locally. No independent review. No ranked README row changes.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
