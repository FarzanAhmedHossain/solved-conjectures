## Summary

Formalizes in Lean the written results on [Ramani's optimal cost problem for graph-constrained port arrays](https://github.com/1337isnot1337/solved-conjectures/tree/9418f6d2b9ce40806931e0102cfa59992e4e1882/results/ramani-port-cost). The status is **partial** (🟡), because one published theorem is assumed.

Proved without hypotheses:

- the cost equals the product bound at every row count when the 3-core is bipartite, with an equitable optimal array;
- the greedy formula for the product bound, and its asymptotic form;
- the exact formula for the cost through an independent set in an auxiliary graph;
- the four-row criterion: under the neighborhood condition, equality at every order, equality at four rows and 3-colorability are equivalent;
- the exact order of the crown construction, and the port graphs from projective planes.

Conditional on the published theorem:

- equality with the product bound for an arbitrary graph and all sufficiently large row counts, and the asymptotic formulas (3) and (8) in general.

The assumed statement is Theorem 3.6 of Glock, Joos, Kim, Kühn and Osthus, on decompositions of typical partite graphs. It is the explicit hypothesis `PartiteDecompositionTheorem J` of every theorem that uses it, never an axiom. The conditions for applying it are proved. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/9418f6d2b9ce40806931e0102cfa59992e4e1882/results/ramani-port-cost/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.RamaniPortCost` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
