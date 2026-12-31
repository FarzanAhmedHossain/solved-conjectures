This formalizes part of the repository's own partial result on [short-cycle half-flow pairs for Tutte's 5-flow conjecture](https://github.com/1337isnot1337/solved-conjectures/blob/6d60633bfa4147dc7adbced22ac5af2a4b5b55e3/results/tutte-five-flow-short-cycle-factors/PROOF.md). The conjecture remains open.

[`PentagonHalfFlows.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/6d60633bfa4147dc7adbced22ac5af2a4b5b55e3/lean/Conjectures/PentagonHalfFlows.lean) proves that on a cubic graph with a pentagon 2-factor a compatible half-flow pair exists **exactly when the quotient multigraph is bipartite**, for arbitrary positions of the matching ends (`halfFlow_iff`). The converse uses Hall's theorem twice to take two matching edges at every pentagon. It also checks that the values of `5α + β` are conserved and nowhere zero, of absolute value from 2 to 8.

Not formalized: the passage to an integer nowhere-zero 5-flow, the hexagon criterion, the Hall slot test, the smoothing and routing results, the thresholds and the integral half-pair obstruction. The status is partial. See the [scope](https://github.com/1337isnot1337/solved-conjectures/blob/6d60633bfa4147dc7adbced22ac5af2a4b5b55e3/results/tutte-five-flow-short-cycle-factors/FORMALIZATION.md), which also records the search for existing Lean.

Checks run locally: `scripts/verify_lean_target.py` on four theorems (strict source, standard axioms only, stock-kernel replay), `check_readme_verification.py` and `check_lean_docs.py`. The full `scripts/verify_lean.sh` and hosted math rendering were not run locally. No independent review. No ranked README row changes.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
