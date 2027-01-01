## Summary

Partial formalization (🟢, a partial Lean proof of a computer-assisted result) of [Gyárfás's nearly bipartite graph conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/e9385fad4594beedc5b572a433a88d81f6218654/results/gyarfas-nearly-bipartite). **The bound of five deletions for all nearly bipartite graphs is not proved in Lean.** The theorems below have no extra hypotheses.

**Proved about graphs**

- Five is sharp: an explicit nearly bipartite graph with 65 vertices becomes bipartite after five deletions and not after four.
- Five deletions suffice for every nearly bipartite subdivision of a Möbius grid of height and width at least three.
- Five deletions suffice if the graph has an odd cycle of length at most five. This is an addition to the written package.
- A nearly bipartite graph has no two disjoint odd cycles and no totally odd subdivision of K₄.
- Subdividing only the horizontal edges of the five-by-five grid does not give a nearly bipartite graph, in either coordinate convention.
- Two gluing lemmas from the projective reduction.

**Finite calculations, checked by the kernel**

- The dichotomy for words of length eleven.
- The path lists and interval inequalities for the six tests at specified gates.
- The enumeration of split configurations, with exactly seven solutions, and the witnesses that exclude six of them.

These concern explicit labelled graphs and inequalities. Their link to embedded graphs is not formalized.

**Not proved**

- The theorem for all graphs.
- The published theorems of Slilaty, Randby and Lam, and the topological steps that use them. They are not stated as hypotheses.
- The exchange of a split with a crossing, and the final contradiction.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/e9385fad4594beedc5b572a433a88d81f6218654/results/gyarfas-nearly-bipartite/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.GyarfasNearlyBipartite` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
