## Summary

Proves in Lean the written results on [the homomorphism threshold of the gem](https://github.com/1337isnot1337/solved-conjectures/tree/fd0a49f448e80a044b3790ff9f2e1343bddef78f/results/homomorphism-threshold-gem), the graph formed by a path on four vertices and one more vertex joined to all of them. Gishboliner, Huang and Liu expected the value 1/3.

- The homomorphism threshold of the gem is 2/5.
- The threshold for graphs of bounded VC-dimension is also 2/5.
- For every ε > 0, every large gem-free graph with minimum degree at least (2/5+ε)n is 4-colourable.
- There are gem-free graphs with minimum degree close to 2n/5 and VC-dimension at most 10 that have no homomorphism to a small gem-free graph. They are not 4-colourable.

The status is **complete** (✅). No published theorem is assumed. The triangle removal lemma and the Andrásfai–Erdős–Sós theorem come from Mathlib. Two context statements from other papers, on the chromatic threshold of the gem and on the wheel K(1,2,2), are not formalized and not used. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/fd0a49f448e80a044b3790ff9f2e1343bddef78f/results/homomorphism-threshold-gem/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.GemHomThreshold` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
