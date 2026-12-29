## Summary

Proves in Lean the written counterexample to the [terminal-set conjecture of Welton, Khudairi and Tuite](https://github.com/1337isnot1337/solved-conjectures/tree/925c9fb3d47f51f17d7b21b83c35a32094e90af0/results/welton-khudairi-tuite-terminal-set). A set of vertices is in general position if no three of them lie on a shortest path. It is terminal if, in addition, every vertex outside it starts a shortest path through two of its members.

- **Counterexample.** Some finite connected graph of diameter four has no terminal set. Such graphs exist at every sufficiently large order.
- **Diameter four is least.** Every finite connected graph of diameter at most three has a terminal set. The written text cites the source for this, and here it is proved.
- **Positive fraction.** There is ε > 0 such that for every large N some graph with N vertices and diameter four has this property: every general-position set leaves at least εN vertices outside it unwitnessed.
- **Cartesian squares.** For such a graph G without a terminal set, no maximal general-position set of the Cartesian square of G lies in a single layer.

The status is **complete** (✅). No published theorem is assumed. The written proof uses the extension theorem of Siniora and Solecki. The Lean proof replaces it by two explicit finite structures. The random auxiliary graph is replaced by a product with a graph from the counting bound of Erdős, which is proved. The constants therefore differ from the text. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/925c9fb3d47f51f17d7b21b83c35a32094e90af0/results/welton-khudairi-tuite-terminal-set/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.WeltonKhudairiTuiteTerminalSet` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
