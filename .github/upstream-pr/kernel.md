This formalizes part of the repository's own partial result on the [kernel method for the List Edge-Coloring Conjecture](https://github.com/1337isnot1337/solved-conjectures/blob/2789e90e4a87c1d01bc9957f445331185d29e517/results/list-edge-coloring/PROOF.md). The conjecture remains open, and the result limits a certificate rather than list colourability.

[`KernelBarrier.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/2789e90e4a87c1d01bc9957f445331185d29e517/lean/Conjectures/KernelBarrier.lean) proves:

- if a kernel-perfect orientation of the line graph gives every edge `uv` at most `(d(u) + d(v) − 2)/2` out-neighbours, then the graph is bipartite and `d(u)`, `d(v)` have the same parity;
- in particular, on a `k`-regular graph, outdegree at most `k − 1` forces bipartiteness.

Not formalized: the converse on bipartite graphs (Galvin's theorem), the factor characterization of irregular graphs, the quantitative slack bounds, prefix slack and absorbing bands. The status is partial. See the [scope](https://github.com/1337isnot1337/solved-conjectures/blob/2789e90e4a87c1d01bc9957f445331185d29e517/results/list-edge-coloring/FORMALIZATION.md), which also records the search for existing Lean.

Checks run locally: `scripts/verify_lean_target.py` on the two theorems (strict source, standard axioms only, stock-kernel replay), `check_readme_verification.py` and `check_lean_docs.py`. The full `scripts/verify_lean.sh` and hosted math rendering were not run locally. No independent review. No ranked README row changes.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
