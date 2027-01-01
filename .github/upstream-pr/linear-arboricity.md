Lean proof of the odd fibre case of `results/linear-arboricity-anchored-blowups`.

**What is proved**
`hasForests_blowup`: let `Q` be split into `k` graphs of maximum degree two, with one anchor edge on each of their cycles, the anchors forming a graph of maximum degree two in which every cycle has an edge whose two neighbouring anchors share a colour. Then the edges of the blow-up `Q[m]` split into `k m + 1` linear forests for every odd `m`.

**Method**
Each colour class is lifted by one matching per template edge, reusing the cycle shifts of `GallaiBlowups`. This replaces the zigzag paths the written proof uses on path components.

**Not covered**
Even fibre sizes, the matching lower bound for regular templates, the grid example and the linear arboricity conjecture itself. The result is marked partial.

**Checks run locally**
`scripts/verify_lean_target.py` on `Conjectures.LinearArboricityBlowups` passed (strict source, owned declarations, kernel replay). README, Lean documentation and site builds passed. The full `verify_lean.sh` run is left to CI.

No independent review.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
