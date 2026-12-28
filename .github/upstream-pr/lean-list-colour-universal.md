## Summary

Proves in Lean the written results on [universal graphs for list colouring](https://github.com/1337isnot1337/solved-conjectures/tree/287859772253c9d64c5e91eb67296c537e5b8bf3/results/list-colour-universal). They answer a question of Huynh, Mohar, Šámal, Thomassen and Wood.

A graph is d-list-colourable if it has a proper colouring from every assignment of lists of d colours to its vertices. A universal graph for a class belongs to the class and contains every member as a subgraph, not necessarily induced. All graphs are finite or countably infinite.

- The class of d-list-colourable graphs has a universal graph exactly when d ≤ 2.
- For d ≥ 3 no countable d-list-colourable graph contains all d-list-colourable graphs of maximum degree at most d + 2.
- For every d some countable k-list-colourable graph contains all countable d-list-colourable graphs. For d ≥ 3 this needs k > d.

The status is **complete** (✅). No published theorem is assumed. Alon's theorem on the choice number of graphs of large minimum degree is proved in the form that is needed. The classification of the 2-list-colourable graphs by Erdős, Rubin and Taylor is not used. The written remark on larger lists gets a smaller list size from a published universal graph for degenerate graphs, and that value is not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/287859772253c9d64c5e91eb67296c537e5b8bf3/results/list-colour-universal/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ListColourUniversal` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
