This formalizes part of the repository's own partial result on [conditional occupancy along induced paths](https://github.com/1337isnot1337/solved-conjectures/blob/045569cfcc73831284ed1bb259daed09a3106c4c/results/frankl-conditional-path-occupancy/PROOF.md). Frankl's conjecture remains open.

[`PathOccupancy.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/045569cfcc73831284ed1bb259daed09a3106c4c/lean/Conjectures/PathOccupancy.lean) proves, for a path whose internal vertices have degree two and whose ends are not adjacent:

- on 11 vertices, the fourth and fifth vertices lie in at most half of the maximal independent sets with any fixed outside trace (bipartiteness is not used);
- on 16 vertices, if no outside vertex sees both ends, in particular in any bipartite graph, the ninth and tenth vertices have share at most 16/37 in every outside trace;
- the unconditional half bound on 11 vertices.

The finite certificates use `decide +kernel` over all end conditions, enumerating words where the written proof multiplies transfer matrices. Not formalized: the uniform weighted limit, the strip and repeated-interface theorems, the equivalence with union-closed families, and the heavy-column counterexample. The status is partial. See the [scope](https://github.com/1337isnot1337/solved-conjectures/blob/045569cfcc73831284ed1bb259daed09a3106c4c/results/frankl-conditional-path-occupancy/FORMALIZATION.md), which also records the search for existing Lean.

Checks run locally: `scripts/verify_lean_target.py` on five theorems (strict source, standard axioms only, stock-kernel replay), `check_readme_verification.py` and `check_lean_docs.py`. The full `scripts/verify_lean.sh` and hosted math rendering were not run locally. No independent review. No ranked README row changes.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
