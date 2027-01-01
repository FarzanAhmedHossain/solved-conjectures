This formalizes part of the repository's own partial result on the [Loebl–Komlós–Sós conjecture around high-degree cores](https://github.com/1337isnot1337/solved-conjectures/blob/fa5d56fce525e5054f6f198754d717e584b91715/results/loebl-komlos-sos-high-degree-cores/README.md). The conjecture remains open.

[`HighDegreeCores.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/fa5d56fce525e5054f6f198754d717e584b91715/lean/Conjectures/HighDegreeCores.lean) proves:

- multiple rounds of leaf absorption, and the one-round core embedding;
- the non-edge relay, for a core of any size `q` with `q − 3` neighbours in the dense set, and the written three-leaf case with `k − 5`;
- the surplus-sensitive deletion inequality for a smallest counterexample, and the bound on neighbours of degree exactly `k`.

Not formalized: the headline density theorem and exact high-core boundary, which rest on the Erdős–Sós theorem with its equality case and on published path and diameter theorems; the counting bounds; and the two-round example. The status is partial. See the [scope](https://github.com/1337isnot1337/solved-conjectures/blob/fa5d56fce525e5054f6f198754d717e584b91715/results/loebl-komlos-sos-high-degree-cores/FORMALIZATION.md), which also records the search for existing Lean.

Checks run locally: `scripts/verify_lean_target.py` on the six theorems (strict source, standard axioms only, stock-kernel replay), `check_readme_verification.py` and `check_lean_docs.py`. The full `scripts/verify_lean.sh` and hosted math rendering were not run locally. No independent review. No ranked README row changes.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
