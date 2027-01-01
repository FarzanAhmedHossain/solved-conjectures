This adds a partial Lean formalization of the [Frankl strip results](results/frankl-conditional-path-occupancy/LAYER-INTERFACES.md): the repeated-layer theorem, which contains the Cartesian strips as the diagonal interface.

**What is proved** (`lean/Conjectures/FranklStrips.lean`)

- `exists_rare_label`: a label, a positive deficit and a margin, the same for every finite host, such that at every deep column the weighted share of each conditioned fiber containing that label is at most one half minus the deficit.
- `exists_rare_edge`: every host with a long enough strip has two adjacent vertices that each lie in at most half of its maximal independent sets.

**Method**

A transfer matrix on pairs of columns, with a five-step bridge between any two states. The module proves the Perron–Frobenius facts it needs: a positive eigenvector, and convergence of the powers of the associated stochastic matrix.

**Not covered**

The conditional bounds along induced paths, the effective constants and the balanced complete bipartite refinement. The result stays partial and Frankl's conjecture is open.

**Checks run locally**

- `scripts/verify_lean_target.py` on both theorems: only `propext`, `Classical.choice`, `Quot.sound`, with stock-kernel replay.
- `check_readme_verification.py`, `check_lean_docs.py` and `build_site.py` pass.

No independent review.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
