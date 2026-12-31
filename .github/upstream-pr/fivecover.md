This formalizes part of the repository's own result on [universal cubic replacements for five-cycle double covers](https://github.com/1337isnot1337/solved-conjectures/blob/fb57373f614d592bdac57dfe4b53e78c8edac31b/results/five-cycle-double-cover-universal-boundary/PROOF.md). Both conjectures remain open.

[`FiveCoverBoundary.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/fb57373f614d592bdac57dfe4b53e78c8edac31b/lean/Conjectures/FiveCoverBoundary.lean) proves:

- a gluing theorem for cubic networks with ports: a boundary extends over the glued network exactly when some labels on the glued wires extend it over both parts;
- the six-vertex network is universal on four ports, and the triangle of them is universal on six ports;
- for every `d ≥ 3`, a cubic network with `d` ports and `19d − 36` vertices extends exactly the `d`-tuples of two-element labels with sum zero.

[`FiveCoverSigned.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/fb57373f614d592bdac57dfe4b53e78c8edac31b/lean/Conjectures/FiveCoverSigned.lean) proves the first part of the orientable version, with roots `e_i - e_j` as labels: conservation on every network, signed gluing, the eight-vertex certificate, and that the sixteen-vertex network extends exactly the zero-sum words of four roots.

Not formalized: planarity and port order, substitution into a multigraph and preservation of bridgelessness, and the orientable theorem beyond four ports and five members. The status is partial. See the [scope](https://github.com/1337isnot1337/solved-conjectures/blob/fb57373f614d592bdac57dfe4b53e78c8edac31b/results/five-cycle-double-cover-universal-boundary/FORMALIZATION.md), which also records the search for existing Lean.

Checks run locally: `scripts/verify_lean_target.py` on the main theorems (strict source, standard axioms only, stock-kernel replay), `check_readme_verification.py` and `check_lean_docs.py`. The full `scripts/verify_lean.sh` and hosted math rendering were not run locally. No independent review. No ranked README row changes.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
