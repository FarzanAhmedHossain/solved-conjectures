This formalizes part of the repository's own partial result on [completing partial Hadamard matrices from sparse cut certificates](https://github.com/1337isnot1337/solved-conjectures/blob/e58e182f065549b90a73799cfc73cdbf021537b2/results/hadamard-sparse-cut-certificates/PROOF.md), Sections 1 and 2. The Hadamard conjecture remains open.

[`HadamardCuts.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/e58e182f065549b90a73799cfc73cdbf021537b2/lean/Conjectures/HadamardCuts.lean) proves:

- a certificate with at most `d` cuts has exactly `d`, balanced and of weight one, and completes the matrix; and the converse;
- a certificate with at most `d + 1` cuts and total weight `d + 1` gives a Hadamard matrix containing the rows other than the all-ones row, and expands that row in the new ones;
- the coefficient dichotomy for an expansion of the all-ones row in four orthogonal sign rows, and the rotation which restores it.

Not formalized: the assembly of the last two into a completion retaining the all-ones row (with the sign changes and the case of fewer than four rows), Sections 3 and 4, and the padding obstruction. The status is partial. See the [scope](https://github.com/1337isnot1337/solved-conjectures/blob/e58e182f065549b90a73799cfc73cdbf021537b2/results/hadamard-sparse-cut-certificates/FORMALIZATION.md).

Checks run locally: `scripts/verify_lean_target.py` on six theorems (strict source, standard axioms only, stock-kernel replay), `check_readme_verification.py` and `check_lean_docs.py`. The full `scripts/verify_lean.sh` and hosted math rendering were not run locally. No independent review. No ranked README row changes.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
