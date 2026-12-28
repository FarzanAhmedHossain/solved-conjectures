## Summary

Proves in Lean the written results on [Parker vectors of generalised wreath products](https://github.com/1337isnot1337/solved-conjectures/tree/def5cef336263aa70b49022b8bea12641f30038b/results/parker-vectors-wreath). They answer Problem 28 on the problem page of Peter Cameron.

The Parker vector of a permutation group G counts the orbits of G, acting by conjugation, on the k-cycles that occur in its elements. The problem asks whether the Parker vector of a generalised wreath product is independent of the partial order when the factors have pairwise coprime orders.

- The answer is yes. There is an explicit formula for every finite partial order in terms of the Parker vectors of the factors.
- The formula is the product formula, which does not involve the partial order, if and only if incomparable factors have coprime orders.
- So the vector is the same for all partial orders if and only if all factors have pairwise coprime orders.

The status is **complete** (✅). No published theorem is assumed, and Parker's lemma is proved. The remark that a chain gives the iterated wreath product is proved for chains of two elements only. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/def5cef336263aa70b49022b8bea12641f30038b/results/parker-vectors-wreath/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ParkerVectorsWreath` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
