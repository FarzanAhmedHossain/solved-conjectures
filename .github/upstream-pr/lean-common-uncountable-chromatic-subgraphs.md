## Summary

Proves in Lean the written results on [common subgraphs of an uncountably chromatic graph and its complement](https://github.com/1337isnot1337/solved-conjectures/tree/10d6549344f95efc3d927cb6f8158521a53c781c/results/common-uncountable-chromatic-subgraphs). They answer Problems 4.2 and 4.3 in the 2015 problem list of D. T. Soukup.

There is a graph G on ω₁, in ZFC, with these properties:

- G, its complement and the product of the two all have chromatic number ℵ₁.
- Every common subgraph of G and its complement has a countable chromatic number.

So this pair is as asked in Problem 4.2, and the answer to Problem 4.3 is no.

The construction needs a Countryman line, an uncountable linear order whose square is a union of countably many chains. The written proof cites Shelah for its existence. Here it is proved in Lean, so the status is **complete** (✅) and no published theorem is assumed. L. Soukup's results under ♢ and by forcing are background and are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/10d6549344f95efc3d927cb6f8158521a53c781c/results/common-uncountable-chromatic-subgraphs/FORMALIZATION.md).

## Checks

- The module compiles with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.CommonUncountableChromatic` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
