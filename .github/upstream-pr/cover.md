This formalizes part of the repository's own partial result on [Erdős–Gyárfás for mixed triangle blow-ups](https://github.com/1337isnot1337/solved-conjectures/blob/4b57968e9d3f79d5bc865d460d16d2b02b7dee91/results/erdos-gyarfas-mixed-cycle-double-covers/PROOF.md): the counting argument behind the `27n/65` bound. The structure it starts from is **assumed**, not derived from the blow-up. The conjecture remains open.

[`CubicCoverWeight.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/4b57968e9d3f79d5bc865d460d16d2b02b7dee91/lean/Conjectures/CubicCoverWeight.lean) proves for a fractional cycle double cover of a cubic graph:

- the total weight through a vertex is three, and each turn has weight one;
- if the cycles used have length five, six or at least nine, and the cycles of length at most six are pairwise disjoint or equal, the total weight is at most `27n/65`, including the parity argument for 9-cycles;
- the Euler characteristic form `11n ≤ -130χ`.

Not formalized: the blow-up, the lifting of skeleton cycles, the derivation of these two hypotheses from the absence of lengths 4, 8 and 16, and the corollaries. The status is partial. See the [scope](https://github.com/1337isnot1337/solved-conjectures/blob/4b57968e9d3f79d5bc865d460d16d2b02b7dee91/results/erdos-gyarfas-mixed-cycle-double-covers/FORMALIZATION.md).

Checks run locally: `scripts/verify_lean_target.py` on four theorems (strict source, standard axioms only, stock-kernel replay), `check_readme_verification.py` and `check_lean_docs.py`. The full `scripts/verify_lean.sh` and hosted math rendering were not run locally. No independent review. No ranked README row changes.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
